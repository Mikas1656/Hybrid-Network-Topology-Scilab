clear;
clc;

NameOfNetwork   = "Hybrid Topology";
NumberOfNodes   = 25;

BusStart  = [1 2 3 4 5 6 7 8 9];
BusEnd    = [2 3 4 5 6 7 8 9 10];

StarStart = [11 11 11 11 11 11 11];
StarEnd   = [12 13 14 15 16 17 18];

RingStart = [19 20 21 22 23 24 25];
RingEnd   = [20 21 22 23 24 25 19];

HybridStart = [4 11 17];
HybridEnd   = [11 19 25];

StartingNodesOfConnection = [BusStart  StarStart  RingStart  HybridStart];
EndingNodesOfConnection   = [BusEnd    StarEnd    RingEnd    HybridEnd];

X_bus  = [100 200 300 400 500 600 700 800 900 1000];
Y_bus  = [250 250 250 250 250 250 250 250 250 250];

X_star = [600 500 550 650 700 650 550 600];
Y_star = [550 650 700 700 650 600 600 550];

X_ring = [950 1050 1100 1050 950 850 850];
Y_ring = [600 650 750 850 900 850 650];

XCoordinatesOfNodes = [X_bus  X_star  X_ring];
YCoordinatesOfNodes = [Y_bus  Y_star  Y_ring];

TopologyGraph = NL_G_MakeGraph( ...
    NameOfNetwork, ...
    NumberOfNodes, ...
    StartingNodesOfConnection, ...
    EndingNodesOfConnection, ...
    XCoordinatesOfNodes, ...
    YCoordinatesOfNodes ...
);

WindowIndex = 1;
NL_G_ShowGraph(TopologyGraph, WindowIndex);
xtitle("Hybrid Topology", "X-Nodes", "Y-Nodes");

WindowIndex = 2;
NL_G_ShowGraphNE(TopologyGraph, WindowIndex);
xtitle("Node and Edge Numbering", "X-Nodes", "Y-Nodes");

NodeColor        = 40;
BorderThickness  = 10;
NodeDiameter     = 25;
WindowIndex      = 3;
ListOfNodes      = 1:25;

[go, f] = NL_G_HighlightNodes( ...
    TopologyGraph, ...
    ListOfNodes, ...
    NodeColor, ...
    BorderThickness, ...
    NodeDiameter, ...
    WindowIndex ...
);

[TotalNodes, TotalEdges] = NL_G_GraphSize(TopologyGraph);

disp(TotalNodes);
disp(TotalEdges);

maxEdges = 0;
maxNode  = 0;

for i = 1:TotalNodes
    EdgeSet = NL_G_EdgesOfNode(TopologyGraph, i);
    if length(EdgeSet) > maxEdges then
        maxEdges = length(EdgeSet);
        maxNode  = i;
    end
end

disp(maxNode);
disp(maxEdges);

EdgeLength = NL_G_EdgesLength( ...
    TopologyGraph.node_x, ...
    TopologyGraph.node_y, ...
    TopologyGraph.head, ...
    TopologyGraph.tail ...
);

disp(EdgeLength);
