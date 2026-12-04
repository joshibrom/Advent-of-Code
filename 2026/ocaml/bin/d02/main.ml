let to_index = function
    | 'r' -> 0
    | 'o' -> 1
    | 'y' -> 2
    | 'g' -> 3
    | 'b' -> 4
    | 'v' -> 5
    | c -> failwith (Format.sprintf "Bad input character '%c'" c)

let count_chars seq =
    let tbl = Hashtbl.create (Seq.length seq) in
    Seq.iter
        (fun c ->
            let n = Option.value ~default:0 (Hashtbl.find_opt tbl c) in
            Hashtbl.replace tbl c (n+1))
        seq;
    tbl

let eval prog =
    Seq.fold_left (fun (pos, dist) x ->
        let delta =
            if x = pos
                then 6
                else if x < pos then 6 - (pos - x) else x - pos
        in
        (x, dist + delta)
    ) (0, 0) prog
    |> snd

let do_p1 str =
    String.to_seq str
    |> Seq.map to_index
    |> eval

let do_p2 str =
    let counts = String.to_seq str |> count_chars in
    String.to_seq "rvbgyo"
    |> Seq.flat_map (fun c ->
        let n = Option.value ~default:0 (Hashtbl.find_opt counts c) in
        String.make n c
        |> String.to_seq
        |> Seq.map to_index
    )
    |> eval

let () =
    let data = "roygbv" in
    do_p1 data |> string_of_int |> print_endline;
    let data = "vbgyor" in
    do_p1 data |> string_of_int |> print_endline;
    let data = "vvvvvv" in
    do_p1 data |> string_of_int |> print_endline;
    let data = Ocaml.Fs.read_file "inputs/d02/input.txt" in
    String.trim data |> do_p1 |> string_of_int |> print_endline;
    let data = "vrvbvg" in
    do_p2 data |> string_of_int |> print_endline;
    let data = "groovyyoyo" in
    do_p2 data |> string_of_int |> print_endline;
    let data = "roygbvroygbvroygbv" in
    do_p2 data |> string_of_int |> print_endline;
    let data = Ocaml.Fs.read_file "inputs/d02/input.txt" in
    String.trim data |> do_p2 |> string_of_int |> print_endline;
