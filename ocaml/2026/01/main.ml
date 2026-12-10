let solve f puzzle =
  let tbl = Hashtbl.create 10 in
  List.iter (fun x -> Utils.hashtbl_incr tbl x 1) puzzle;
  Hashtbl.to_seq tbl |> List.of_seq |> List.sort f |> List.take 3
  |> List.map fst |> Utils.product

let snd_desc a b = compare (snd b) (snd a)

let () =
  let puzzle =
    Utils.read_lines Sys.argv.(1) |> String.concat " " |> Utils.parse_integers
  in
  solve snd_desc puzzle |> Printf.printf "Part 1: %d\n";
  solve (Fun.flip snd_desc) puzzle |> Printf.printf "Part 2: %d\n"
