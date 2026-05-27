package com.example.toystoremanagementsystem.util;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class FileHandler {

    // File ෙකොන් සියලු lines read
    public static List<String> readAllLines(String filePath) {
        List<String> lines = new ArrayList<>();
        File file = new File(filePath);

        if (!file.exists()) {
            try {
                file.getParentFile().mkdirs();
                file.createNewFile();
            } catch (IOException e) {
                System.err.println("File create error: " + e.getMessage());
            }
            return lines;
        }

        try (BufferedReader reader =
                     new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    lines.add(line.trim());
                }
            }
        } catch (IOException e) {
            System.err.println("Read error: " + e.getMessage());
        }
        return lines;
    }

    // File ට සියලු lines write (Overwrite)
    public static void writeAllLines(String filePath, List<String> lines) {
        File file = new File(filePath);
        if (file.getParentFile() != null) {
            file.getParentFile().mkdirs();
        }
        try (BufferedWriter writer =
                     new BufferedWriter(new FileWriter(file, false))) {
            for (String line : lines) {
                writer.write(line);
                writer.newLine();
            }
        } catch (IOException e) {
            System.err.println("Write error: " + e.getMessage());
        }
    }

    // File ට line append (Add)
    public static void appendLine(String filePath, String line) {
        File file = new File(filePath);
        if (file.getParentFile() != null) {
            file.getParentFile().mkdirs();
        }
        try (BufferedWriter writer =
                     new BufferedWriter(new FileWriter(file, true))) {
            writer.write(line);
            writer.newLine();
        } catch (IOException e) {
            System.err.println("Append error: " + e.getMessage());
        }
    }

    // ID by line delete
    public static boolean deleteLineById(String filePath,
                                         String id, int idPosition) {
        List<String> lines = readAllLines(filePath);
        boolean found = false;
        List<String> updated = new ArrayList<>();

        for (String line : lines) {
            String[] parts = line.split(",");
            if (parts.length > idPosition &&
                    parts[idPosition].equals(id)) {
                found = true;
            } else {
                updated.add(line);
            }
        }

        if (found) writeAllLines(filePath, updated);
        return found;
    }

    // ID by line update
    public static boolean updateLineById(String filePath, String id,
                                         int idPosition, String newLine) {
        List<String> lines = readAllLines(filePath);
        boolean found = false;

        for (int i = 0; i < lines.size(); i++) {
            String[] parts = lines.get(i).split(",");
            if (parts.length > idPosition &&
                    parts[idPosition].equals(id)) {
                lines.set(i, newLine);
                found = true;
            }
        }

        if (found) writeAllLines(filePath, lines);
        return found;
    }
}
