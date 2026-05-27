package com.example.toystoremanagementsystem.service;

import com.example.toystoremanagementsystem.model.Toy;
import com.example.toystoremanagementsystem.datastructure.ToyLinkedList;
import com.example.toystoremanagementsystem.algorithm.SelectionSort;
import com.example.toystoremanagementsystem.util.FileHandler;

import org.springframework.stereotype.Service;
import java.util.List;
import java.util.ArrayList;

@Service
public class ToyService {

    private final ToyLinkedList toyLinkedList = new ToyLinkedList();
    private static final String TOYS_FILE = "data/toys.txt";

    // Constructor - startup ලදී file data load කරනවා
    public ToyService() {
        loadToysFromFile();
        System.out.println("ToyService initialized. Toys loaded: "
                + toyLinkedList.getSize());
    }

    // ========== FILE LOAD & SAVE ==========

    private void loadToysFromFile() {
        List<String> lines = FileHandler.readAllLines(TOYS_FILE);
        for (String line : lines) {
            Toy toy = Toy.fromFileString(line);
            if (toy != null) {
                toyLinkedList.addToy(toy);
            }
        }
    }

    private void saveToysToFile() {
        List<Toy> toys = toyLinkedList.getAllToys();
        List<String> lines = new ArrayList<>();
        for (Toy toy : toys) {
            lines.add(toy.toFileString());
        }
        FileHandler.writeAllLines(TOYS_FILE, lines);
    }

    // ========== CREATE ==========

    public void addToy(Toy toy) {
        toyLinkedList.addToy(toy);
        FileHandler.appendLine(TOYS_FILE, toy.toFileString());
    }

    // ========== READ ==========

    public List<Toy> getAllToys() {
        return toyLinkedList.getAllToys();
    }

    public Toy getToyById(String toyId) {
        return toyLinkedList.searchById(toyId);
    }

    public List<Toy> searchByName(String name) {
        return toyLinkedList.searchByName(name);
    }

    public int getToyCount() {
        return toyLinkedList.getSize();
    }

    // ========== SORT (Selection Sort) ==========

    public List<Toy> getToysSortedByAge() {
        List<Toy> toys = toyLinkedList.getAllToys();
        return SelectionSort.sortByAgeGroup(toys);
    }

    public List<Toy> getToysSortedByPrice() {
        List<Toy> toys = toyLinkedList.getAllToys();
        return SelectionSort.sortByPrice(toys);
    }

    public List<Toy> getToysSortedByName() {
        List<Toy> toys = toyLinkedList.getAllToys();
        return SelectionSort.sortByName(toys);
    }

    // ========== UPDATE ==========

    public boolean updateToy(String toyId, Toy updatedToy) {
        updatedToy.setToyId(toyId);
        boolean updated = toyLinkedList.updateToy(toyId, updatedToy);
        if (updated) {
            saveToysToFile();
        }
        return updated;
    }

    /**
     * ඇණවුමක් කළ පසු ස්ටොක් එක (Quantity) අඩු කිරීම සඳහා භාවිතා කරයි.
     * @param toyId - අදාළ සෙල්ලම් බඩුවේ ID එක
     * @param quantityToReduce - අඩු කළ යුතු ප්‍රමාණය
     */
    public void updateToyStock(String toyId, int quantityToReduce) {
        Toy toy = toyLinkedList.searchById(toyId);
        if (toy != null) {
            int currentQty = toy.getQuantity();
            // ස්ටොක් එක 0 ට වඩා අඩු නොවීමට වගබලා ගනී
            toy.setQuantity(Math.max(0, currentQty - quantityToReduce));

            // Memory එකේ (Linked List) අගය වෙනස් කළ නිසා එය File එකටද ලියමු
            saveToysToFile();
            System.out.println("Stock updated for Toy ID: " + toyId + ". New Qty: " + toy.getQuantity());
        }
    }

    // ========== DELETE ==========

    public boolean deleteToy(String toyId) {
        boolean deleted = toyLinkedList.deleteToy(toyId);
        if (deleted) {
            // FileHandler හරහා file එකේ අදාළ පේළිය ඉවත් කිරීම
            FileHandler.deleteLineById(TOYS_FILE, toyId, 0);
        }
        return deleted;
    }
}