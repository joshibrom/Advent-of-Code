let count_ints items =
    let tbl = Hashtbl.create (List.length items) in
    List.iter
        (fun x ->
            let n = Option.value ~default:0 (Hashtbl.find_opt tbl x) in
            Hashtbl.replace tbl x (n+1))
        items;
    tbl

let n_of_items n sorter items =
    count_ints items
    |> Hashtbl.to_seq
    |> List.of_seq
    |> List.sort sorter
    |> List.take n
    |> List.map (fun x -> fst x)

let top_n_of_items n items =
    n_of_items n (fun a b -> compare (snd b) (snd a)) items

let least_n_of_items n items =
    n_of_items n (fun a b -> compare (snd a) (snd b)) items

let do_p1 str =
    String.split_on_char '\n' str
    |> List.map (fun id -> int_of_string id)
    |> top_n_of_items 3
    |> List.fold_left (fun x acc -> x * acc) 1

let do_p2 str =
    String.split_on_char '\n' str
    |> List.map (fun id -> int_of_string id)
    |> least_n_of_items 3
    |> List.fold_left (fun x acc -> x * acc) 1

let () =
    let data = Ocaml.Fs.read_file "inputs/d01/example.txt" in
    String.trim data
    |> do_p1
    |> string_of_int
    |> print_endline;
    String.trim data
    |> do_p2
    |> string_of_int
    |> print_endline;;
    let data = Ocaml.Fs.read_file "inputs/d01/input.txt" in
    String.trim data
    |> do_p1
    |> string_of_int
    |> print_endline;
    String.trim data
    |> do_p2
    |> string_of_int
    |> print_endline;
