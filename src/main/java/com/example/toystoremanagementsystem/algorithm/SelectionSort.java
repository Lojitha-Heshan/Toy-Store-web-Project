package com.example.toystoremanagementsystem.algorithm;

import com.example.toystoremanagementsystem.model.Toy;
import java.util.ArrayList;
import java.util.List;

public class SelectionSort {

    // Sort by Age Group
    public static List<Toy> sortByAgeGroup(List<Toy> toys) {
        List<Toy> sorted = new ArrayList<>(toys);
        int n = sorted.size();

        for (int i = 0; i < n - 1; i++) {
            int minIdx = i;
            for (int j = i + 1; j < n; j++) {
                if (sorted.get(j).getAgeGroup() < sorted.get(minIdx).getAgeGroup()) {
                    minIdx = j;
                }
            }
            Toy temp = sorted.get(minIdx);
            sorted.set(minIdx, sorted.get(i));
            sorted.set(i, temp);
        }
        return sorted;
    }

    // Sort by Price
    public static List<Toy> sortByPrice(List<Toy> toys) {
        List<Toy> sorted = new ArrayList<>(toys);
        int n = sorted.size();

        for (int i = 0; i < n - 1; i++) {
            int minIdx = i;
            for (int j = i + 1; j < n; j++) {
                if (sorted.get(j).getPrice() < sorted.get(minIdx).getPrice()) {
                    minIdx = j;
                }
            }
            Toy temp = sorted.get(minIdx);
            sorted.set(minIdx, sorted.get(i));
            sorted.set(i, temp);
        }
        return sorted;
    }

    // Sort by Name
    public static List<Toy> sortByName(List<Toy> toys) {
        List<Toy> sorted = new ArrayList<>(toys);
        int n = sorted.size();

        for (int i = 0; i < n - 1; i++) {
            int minIdx = i;
            for (int j = i + 1; j < n; j++) {
                if (sorted.get(j).getName().compareTo(sorted.get(minIdx).getName()) < 0) {
                    minIdx = j;
                }
            }
            Toy temp = sorted.get(minIdx);
            sorted.set(minIdx, sorted.get(i));
            sorted.set(i, temp);
        }
        return sorted;
    }
}
