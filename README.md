# Sequential Circuits: Latches

In this lab, you’ve learned about edge sensitive circuits and explored some of the power therein.

## Rubric

|Item|Description|Value|
|-|-|-|
|Summary Answers|Your writings about what you learned in this lab.|25%|
|Question 1|Your answers to the question|25%|
|Question 2|Your answers to the question|25%|
|Question 3|Your answers to the question|25%|

## Names

Austin Bartram, Colby Allen

## Summary

In this lab, we learned how to implement D, JK, and T flip flops and use them to drive switches and LEDs on the Basys board. We also learned the difference between level sensitive and edge sensitive circuits, and how edge triggered storage allows digital systems to update in a controlled/predictable way.

## Lab Questions

### What is difference between edge and level sensitive circuits?

Edge sensitive circuits update their outputs only at the instant of a rising or falling clock edge. Level sensitive circuits can continuously update their outputs for as long as the enable or clock signal is asserted. Because of this, edge sensitive circuits are more controlled and predictable in synchronous systems.

### Why is it important to declare initial state?

It is important to declare an initial state so that the circuit begins with known output values instead of undefined ones. Without an initial state, it becomes difficult to reliably predict or track the output after a sequence of input changes and clock triggers.

### What do edge sensitive circuits let us build?

Edge sensitive circuits let us build systems that store values in a controlled way and remain synchronized with other components in larger digital designs.

