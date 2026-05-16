// AFM Hexagonal Chain - 12 Atoms on the Perimeter
// Parametric 3D printable model

// --- Parameters to Change ---
hex_radius = 15.0;          // Distance from the center to the corner atoms (mm)
corner_atom_radius = 3.5;   // Radius of the 6 corner atoms (larger) (mm)
mid_atom_radius = 1.8;      // Radius of the 6 edge-center atoms (smaller) (mm)
rod_radius = 0.8;           // Radius of the connecting hexagonal ring (mm)
resolution = 100;            // Facets for spheres (higher = smoother)

// --- Logic & Geometry ---
module afm_chain_ring() {
    // Loop through the 6 sides of the hexagon
    for (i = [0 : 5]) {
        // Calculate angles for the current corner and the next corner
        angle1 = i * 60;
        angle2 = ((i + 1) % 6) * 60;

        // Coordinates for the current corner
        x1 = hex_radius * cos(angle1);
        y1 = hex_radius * sin(angle1);

        // Coordinates for the next corner
        x2 = hex_radius * cos(angle2);
        y2 = hex_radius * sin(angle2);

        // Coordinates for the midpoint on the edge between the two corners
        x_mid = (x1 + x2) / 2;
        y_mid = (y1 + y2) / 2;

        // 1. Draw the Corner Atom (Large)
        translate([x1, y1, 0])
            sphere(r = corner_atom_radius, $fn = resolution);

        // 2. Draw the Midpoint Atom (Small)
        translate([x_mid, y_mid, 0])
            sphere(r = mid_atom_radius, $fn = resolution);

        // 3. Draw the Connecting Rod along the edge
        // Using hull() between two smaller spheres creates a perfect cylinder
        // that seamlessly merges with the atoms.
        hull() {
            translate([x1, y1, 0]) sphere(r = rod_radius, $fn = resolution/2);
            translate([x2, y2, 0]) sphere(r = rod_radius, $fn = resolution/2);
        }
    }
}

// --- Render Model ---
afm_chain_ring();