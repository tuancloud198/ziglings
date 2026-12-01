//
//    "Elephants walking
//     Along the trails
//
//     Are holding hands
//     By holding tails."
//
//     from Holding Hands
//       by Lenore M. Link
//
const std = @import("std");

const Elephant = struct {
    letter: u8,
    tail: *Elephant = undefined,
    visited: bool = false,
};

pub fn main() void {
    var elephantDummy = Elephant{ .letter = 'D', .visited = true, .tail = undefined };
    var elephantC = Elephant{ .letter = 'C', .visited = false, .tail = &elephantDummy, };
    var elephantB = Elephant{ .letter = 'B', .visited = false, .tail = &elephantC, };
    var elephantA = Elephant{ .letter = 'A', .visited = false, .tail = &elephantB, };
    visitElephants(&elephantA);

    std.debug.print("\n", .{});
}

// This function visits all elephants once, starting with the
// first elephant and following the tails to the next elephant.
// If we did not "mark" the elephants as visited (by setting
// visited=true), then this would loop infinitely!
fn visitElephants(first_elephant: *Elephant) void {
    var e = first_elephant;

    while (!e.visited) {
        std.debug.print("Elephant {u}. ", .{e.letter});
        e.visited = true;
        e = e.tail;
    }
}
