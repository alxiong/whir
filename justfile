fmt:
	jq . outputs/bench_output.json > tmp && mv tmp outputs/bench_output.json
bench-pcs $RAYON_NUM_THREADS="1":
	echo $RAYON_NUM_THREADS
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 19
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 20
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 21
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 22
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 23
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 24

	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 19 --sec ProvableList
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 20 --sec ProvableList
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 21 --sec ProvableList
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 22 --sec ProvableList
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 23 --sec ProvableList
	cargo run --release --bin benchmark -- --field Field256 -r 4 -d 24 --sec ProvableList

	just fmt


bench-pcs-no-grind $RAYON_NUM_THREADS="1":
	echo $RAYON_NUM_THREADS
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 19
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 20
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 21
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 22
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 23
	cargo run --release --bin benchmark -- --field Field256 -r 4 -p 0 --reps 10 -d 24
	just fmt


