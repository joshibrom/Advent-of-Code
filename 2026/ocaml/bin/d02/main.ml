let to_index c =
    match c with
    | 'r' -> 0
    | 'o' -> 1
    | 'y' -> 2
    | 'g' -> 3
    | 'b' -> 4
    | 'v' -> 5
    | _ -> failwith (Format.sprintf "Bad input character '%c'" c)

let do_p1 str =
    String.to_seq str
    |> Seq.map to_index
    |> Seq.fold_left (fun (pos, dist) x ->
        (* let delta = if x == pos then 6 else Int.abs (pos - x) in *)
        let delta =
            if x == pos
                then 6
                else if x < pos then 6 - (pos - x) else x - pos
        in
        (x, dist + delta)
    ) (0, 0)
    |> snd

let () =
    let data = "roygbv" in
    do_p1 data |> string_of_int |> print_endline;;
    let data = "vbgyor" in
    do_p1 data |> string_of_int |> print_endline;;
    let data = "vvvvvv" in
    do_p1 data |> string_of_int |> print_endline;;
    let data = Ocaml.Fs.read_file "inputs/d02/input.txt" in
    String.trim data |> do_p1 |> string_of_int |> print_endline;;
