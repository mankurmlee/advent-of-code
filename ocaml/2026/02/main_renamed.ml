let waypointPositions =
  String.to_seq " oygbvr"
  |> Seq.mapi (fun i waypointChar -> (waypointChar, i))
  |> Hashtbl.of_seq

let rec evaluateSequence position travelDist = function
  | [] -> travelDist
  | nextPos :: sequence ->
      let waypointLength = if nextPos > position then 0 else 6 in
      evaluateSequence nextPos
        (travelDist + nextPos - position + waypointLength)
        sequence

let solve instructionSet =
  let positions =
    String.to_seq instructionSet
    |> List.of_seq
    |> List.map (Hashtbl.find waypointPositions)
  in
  evaluateSequence 6 0 positions |> Printf.printf "Part 1: %d\n";
  List.sort (Fun.flip compare) positions
  |> evaluateSequence 6 0
  |> Printf.printf "Part 2: %d\n"

let () = Utils.read_lines Sys.argv.(1) |> List.iter solve
