let link a acc b = (a, b) :: (b, a) :: acc

let parse_line acc line =
  let ints = Utils.parse_integers line in
  List.fold_left (link (List.hd ints)) acc (List.tl ints)

let parse lines =
  let graph = Hashtbl.create 10 in
  List.fold_left parse_line [] lines
  |> List.iter (fun (a, b) -> Utils.hashtbl_append graph a b);
  let adj_count node = Hashtbl.find graph node |> List.length in
  let has_adjs others node =
    let adjs = Hashtbl.find graph node in
    List.for_all (fun x -> List.mem x adjs) others
  in
  let size = Hashtbl.length graph |> float_of_int |> sqrt |> int_of_float in
  let seen = Hashtbl.create (size * size) in
  let find_node = function
    | [] ->
        Hashtbl.to_seq_keys graph
        |> Seq.find (fun x -> adj_count x = 2)
        |> Option.get
    | [ node ] ->
        Hashtbl.find graph node
        |> List.find (fun x -> (not (Hashtbl.mem seen x)) && adj_count x < 4)
    | nodes ->
        List.hd nodes |> Hashtbl.find graph
        |> List.find (fun x -> (not (Hashtbl.mem seen x)) && has_adjs nodes x)
  in
  let arr = Array.make (size * size) 0 in
  let fill i _ =
    let x, y = (i mod size, i / size) in
    let node_w = if x < 1 then None else Some arr.((size * y) + x - 1) in
    let node_n = if y < 1 then None else Some arr.((size * (y - 1)) + x) in
    let node = List.filter_map Fun.id [ node_w; node_n ] |> find_node in
    Hashtbl.add seen node ();
    node
  in
  Array.mapi_inplace fill arr;
  (size, arr)

let part1 (size, arr) =
  let mid = size lsr 1 in
  arr.((size * mid) + mid)

let find_index x (size, arr) =
  let i = Array.find_index (( = ) x) arr |> Option.get in
  i mod size, i / size

let part2 ((size, arr) as puzzle) =
  find_index 1 puzzle |> Utils.show_vec |> Printf.printf "1) %s\n";
  find_index 2 puzzle |> Utils.show_vec |> Printf.printf "2) %s\n";
  find_index 3 puzzle |> Utils.show_vec |> Printf.printf "3) %s\n";
  find_index 2026 puzzle |> Utils.show_vec |> Printf.printf "x) %s\n"

let () =
  let puzzle = Utils.read_lines Sys.argv.(1) |> parse in
  Printf.printf "Part 1: %d\n" (part1 puzzle);
  part2 puzzle