use std::str::FromStr;

#[derive(PartialEq)]
enum Cell {
    Tree,
    Ground,
}

impl TryFrom<char> for Cell {
    type Error = String;

    fn try_from(value: char) -> Result<Self, Self::Error> {
        match value {
            '#' => Ok(Self::Tree),
            '.' => Ok(Self::Ground),
            _ => Err(format!("Unknown value {value}")),
        }
    }
}

struct MapGrid(Vec<Vec<Cell>>);

impl MapGrid {
    pub fn is_tree_cell(&self, coord: (usize, usize)) -> bool {
        let Some(row) = self.0.get(coord.1) else {
            return false;
        };
        match row.get(coord.0) {
            Some(cell) => cell == &Cell::Tree,
            None => false,
        }
    }
}

impl std::str::FromStr for MapGrid {
    type Err = String;

    fn from_str(s: &str) -> Result<Self, Self::Err> {
        let grid = s
            .lines()
            .map(|ln| ln.trim().chars().map(Cell::try_from).collect())
            .collect::<Result<_, _>>()?;
        Ok(MapGrid(grid))
    }
}

fn try_search_square(grid: &MapGrid, root: (usize, usize), size: usize) -> bool {
    let coords = [
        root,
        (root.0 + size, root.1),
        (root.0, root.1 + size),
        (root.0 + size, root.1 + size),
    ];
    coords
        .into_iter()
        .map(|coord| grid.is_tree_cell(coord))
        .all(|b| b)
}

fn do_p1(input: &str) -> usize {
    let grid = MapGrid::from_str(input).expect("Input must be valid map");
    let length = grid.0.len();
    let mut n_squares = 0;

    for (y, row) in grid.0.iter().enumerate() {
        for x in 0..row.len() {
            for sz in 1..=length {
                if try_search_square(&grid, (x, y), sz) {
                    n_squares += 1;
                }
            }
        }
    }

    n_squares
}

fn do_p2(_input: &str) -> usize {
    todo!()
}

fn main() {
    let input = std::fs::read_to_string("inputs/d03.txt").unwrap();
    println!("D01P01: {}", do_p1(&input));
    println!("D01P02: {}", do_p2(&input));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn find_one_square() {
        const MAPS: [&str; 4] = [
            "#...#
.....
.....
.....
#...#",
            ".#..#
.....
.....
.#..#
.....",
            ".....
.....
.##..
.##..
.....",
            "#.###
.##.#
##.##
.#.#.
.##.#",
        ];

        MAPS.iter().for_each(|m| assert_eq!(do_p1(&m), 1))
    }

    #[test]
    fn find_two_squares() {
        const MAPS: [&str; 4] = [
            "#..#
.##.
.##.
#..#",
            "#...#
.....
..#.#
.....
#.#.#",
            "#...#..
.......
..#...#
.......
#...#..
.......
..#...#",
            "#...#..
.......
..#...#
.......
#...#..
.......
..#...#",
        ];

        MAPS.iter().for_each(|m| assert_eq!(do_p1(&m), 2))
    }

    #[test]
    fn find_five_squares() {
        const MAP: &str = "#.#.#
.....
#.#.#
.....
#.#.#";
        assert_eq!(do_p1(MAP), 5)
    }

    #[test]
    fn find_thirty_squares() {
        const MAP: &str = "#####
#####
#####
#####
#####";
        assert_eq!(do_p1(MAP), 30)
    }
}
