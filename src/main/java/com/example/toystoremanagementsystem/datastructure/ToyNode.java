package com.example.toystoremanagementsystem.datastructure;

import com.example.toystoremanagementsystem.model.Toy;

public class ToyNode {

    public Toy toy;
    public ToyNode next;

    public ToyNode(Toy toy) {
        this.toy = toy;
        this.next = null;
    }
}