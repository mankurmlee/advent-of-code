let parse lines =
  let grid = Hashtbl.create 10 in
  List.map (Fun.compose List.of_seq String.to_seq) lines
  |> List.iteri (fun y ->
      List.iteri (fun x c -> if c = '#' then Hashtbl.add grid (x, y) ()));
  grid

let forms_square grid (x_nw, y_nw) (x_ne, y_ne) =
  let dx = x_ne - x_nw in
  let dy = y_ne - y_nw in
  if dy < 0 || dx < 1 then None
  else
    let has_sw = Hashtbl.mem grid (x_nw - dy, y_nw + dx) in
    let has_se = Hashtbl.mem grid (x_ne - dy, y_ne + dx) in
    if has_sw && has_se then Some (dy = 0) else None

let rec get_squares grid acc = function
  | [] -> acc
  | tree :: other_trees ->
      let squares = List.filter_map (forms_square grid tree) other_trees in
      get_squares grid (squares @ acc) other_trees

let () =
  let grid = Utils.read_lines Sys.argv.(1) |> parse in
  let trees = Hashtbl.to_seq_keys grid |> List.of_seq |> List.sort compare in
  let squares = get_squares grid [] trees in
  Printf.printf "Part 1: %d\n" (List.length (List.filter Fun.id squares));
  Printf.printf "Part 2: %d\n" (List.length squares)
