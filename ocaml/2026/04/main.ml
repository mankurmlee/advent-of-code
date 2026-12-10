let rec check_cost cost barcode =
  let tbl = Hashtbl.create 10 in
  let rec check = function
    | [] -> cost
    | (index, ch) :: rest -> (
        let key = index mod cost in
        match Hashtbl.find_opt tbl key with
        | Some v -> if v = ch then check rest else check_cost (cost + 1) barcode
        | None ->
            Hashtbl.add tbl key ch;
            check rest)
  in
  check barcode

let parse line =
  String.to_seqi line |> List.of_seq |> List.filter (fun x -> snd x <> '?')

let () =
  let barcodes = Utils.read_lines Sys.argv.(1) in
  let get_cost barcode = parse barcode |> check_cost 1 in
  Printf.printf "Part 1: %d\n" (Utils.sum (List.map get_cost barcodes));
  Printf.printf "Part 2: %d\n" (get_cost (String.concat "" barcodes))
