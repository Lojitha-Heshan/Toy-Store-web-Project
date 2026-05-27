package com.example.toystoremanagementsystem.datastructure;

import com.example.toystoremanagementsystem.model.Toy;
import java.util.ArrayList;
import java.util.List;

public class ToyLinkedList {

    private ToyNode head;
    private int size;

    public ToyLinkedList() {
        head = null;
        size = 0;
    }

    // ========== ADD ==========
    public void addToy(Toy toy) {
        ToyNode newNode = new ToyNode(toy);
        if (head == null) {
            head = newNode;
        } else {
            ToyNode current = head;
            while (current.next != null) {
                current = current.next;
            }
            current.next = newNode;
        }
        size++;
    }

    // ========== SEARCH BY ID ==========
    public Toy searchById(String toyId) {
        ToyNode current = head;
        while (current != null) {
            if (current.toy.getToyId().equals(toyId)) {
                return current.toy;
            }
            current = current.next;
        }
        return null;
    }

    // ========== SEARCH BY NAME ==========
    public List<Toy> searchByName(String name) {
        List<Toy> result = new ArrayList<>();
        ToyNode current = head;
        while (current != null) {
            if (current.toy.getName().toLowerCase()
                    .contains(name.toLowerCase())) {
                result.add(current.toy);
            }
            current = current.next;
        }
        return result;
    }

    // ========== UPDATE ==========
    public boolean updateToy(String toyId, Toy updatedToy) {
        ToyNode current = head;
        while (current != null) {
            if (current.toy.getToyId().equals(toyId)) {
                current.toy = updatedToy;
                return true;
            }
            current = current.next;
        }
        return false;
    }

    // ========== DELETE ==========
    public boolean deleteToy(String toyId) {
        if (head == null) return false;

        if (head.toy.getToyId().equals(toyId)) {
            head = head.next;
            size--;
            return true;
        }

        ToyNode current = head;
        while (current.next != null) {
            if (current.next.toy.getToyId().equals(toyId)) {
                current.next = current.next.next;
                size--;
                return true;
            }
            current = current.next;
        }
        return false;
    }

    // ========== GET ALL ==========
    public List<Toy> getAllToys() {
        List<Toy> toys = new ArrayList<>();
        ToyNode current = head;
        while (current != null) {
            toys.add(current.toy);
            current = current.next;
        }
        return toys;
    }

    // ========== SIZE ==========
    public int getSize() { return size; }

    public boolean isEmpty() { return head == null; }
}