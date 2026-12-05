import Round2uBatch2455Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2455G144 : Budget r2455Packed 2455 r2455Den 2304 16 1 := by decide +kernel
private theorem r2455G145 : Budget r2455Packed 2455 r2455Den 2320 16 1 := by decide +kernel
private theorem r2455G146 : Budget r2455Packed 2455 r2455Den 2336 16 1 := by decide +kernel
private theorem r2455G147 : Budget r2455Packed 2455 r2455Den 2352 16 1 := by decide +kernel
private theorem r2455G148 : Budget r2455Packed 2455 r2455Den 2368 16 2 := by decide +kernel
private theorem r2455G149 : Budget r2455Packed 2455 r2455Den 2384 16 48 := by decide +kernel
private theorem r2455G150 : Budget r2455Packed 2455 r2455Den 2400 16 32 := by decide +kernel
private theorem r2455G151 : Budget r2455Packed 2455 r2455Den 2416 16 42 := by decide +kernel
private theorem r2455G152 : Budget r2455Packed 2455 r2455Den 2432 16 44 := by decide +kernel
private theorem r2455G153 : Budget r2455Packed 2455 r2455Den 2448 16 47 := by decide +kernel
private theorem r2455G154 : Budget r2455Packed 2455 r2455Den 2464 16 23 := by decide +kernel
private theorem r2455G155 : Budget r2455Packed 2455 r2455Den 2480 16 13 := by decide +kernel
private theorem r2455G156 : Budget r2455Packed 2455 r2455Den 2496 16 33 := by decide +kernel
private theorem r2455G157 : Budget r2455Packed 2455 r2455Den 2512 16 28 := by decide +kernel
private theorem r2455G158 : Budget r2455Packed 2455 r2455Den 2528 16 25 := by decide +kernel
private theorem r2455G159 : Budget r2455Packed 2455 r2455Den 2544 16 59 := by decide +kernel
private theorem r2455G160 : Budget r2455Packed 2455 r2455Den 2560 16 67 := by decide +kernel
private theorem r2455G161 : Budget r2455Packed 2455 r2455Den 2576 16 44 := by decide +kernel
private theorem r2455G162 : Budget r2455Packed 2455 r2455Den 2592 16 78 := by decide +kernel
private theorem r2455G163 : Budget r2455Packed 2455 r2455Den 2608 16 127 := by decide +kernel
private theorem r2455G164 : Budget r2455Packed 2455 r2455Den 2624 16 146 := by decide +kernel
private theorem r2455G165 : Budget r2455Packed 2455 r2455Den 2640 16 199 := by decide +kernel
private theorem r2455G166 : Budget r2455Packed 2455 r2455Den 2656 16 206 := by decide +kernel
private theorem r2455G167 : Budget r2455Packed 2455 r2455Den 2672 16 261 := by decide +kernel
private theorem r2455G168 : Budget r2455Packed 2455 r2455Den 2688 16 6 := by decide +kernel
private theorem r2455G169 : Budget r2455Packed 2455 r2455Den 2704 4 0 := by decide +kernel
private theorem r2455S2304N32 : Budget r2455Packed 2455 r2455Den 2304 32 2 := @join r2455Packed 2455 r2455Den 2304 16 16 1 1 r2455G144 r2455G145
private theorem r2455S2336N32 : Budget r2455Packed 2455 r2455Den 2336 32 2 := @join r2455Packed 2455 r2455Den 2336 16 16 1 1 r2455G146 r2455G147
private theorem r2455S2368N32 : Budget r2455Packed 2455 r2455Den 2368 32 50 := @join r2455Packed 2455 r2455Den 2368 16 16 2 48 r2455G148 r2455G149
private theorem r2455S2400N32 : Budget r2455Packed 2455 r2455Den 2400 32 74 := @join r2455Packed 2455 r2455Den 2400 16 16 32 42 r2455G150 r2455G151
private theorem r2455S2432N32 : Budget r2455Packed 2455 r2455Den 2432 32 91 := @join r2455Packed 2455 r2455Den 2432 16 16 44 47 r2455G152 r2455G153
private theorem r2455S2464N32 : Budget r2455Packed 2455 r2455Den 2464 32 36 := @join r2455Packed 2455 r2455Den 2464 16 16 23 13 r2455G154 r2455G155
private theorem r2455S2496N32 : Budget r2455Packed 2455 r2455Den 2496 32 61 := @join r2455Packed 2455 r2455Den 2496 16 16 33 28 r2455G156 r2455G157
private theorem r2455S2528N32 : Budget r2455Packed 2455 r2455Den 2528 32 84 := @join r2455Packed 2455 r2455Den 2528 16 16 25 59 r2455G158 r2455G159
private theorem r2455S2560N32 : Budget r2455Packed 2455 r2455Den 2560 32 111 := @join r2455Packed 2455 r2455Den 2560 16 16 67 44 r2455G160 r2455G161
private theorem r2455S2592N32 : Budget r2455Packed 2455 r2455Den 2592 32 205 := @join r2455Packed 2455 r2455Den 2592 16 16 78 127 r2455G162 r2455G163
private theorem r2455S2624N32 : Budget r2455Packed 2455 r2455Den 2624 32 345 := @join r2455Packed 2455 r2455Den 2624 16 16 146 199 r2455G164 r2455G165
private theorem r2455S2656N32 : Budget r2455Packed 2455 r2455Den 2656 32 467 := @join r2455Packed 2455 r2455Den 2656 16 16 206 261 r2455G166 r2455G167
private theorem r2455S2688N20 : Budget r2455Packed 2455 r2455Den 2688 20 6 := @join r2455Packed 2455 r2455Den 2688 16 4 6 0 r2455G168 r2455G169
private theorem r2455S2304N64 : Budget r2455Packed 2455 r2455Den 2304 64 4 := @join r2455Packed 2455 r2455Den 2304 32 32 2 2 r2455S2304N32 r2455S2336N32
private theorem r2455S2368N64 : Budget r2455Packed 2455 r2455Den 2368 64 124 := @join r2455Packed 2455 r2455Den 2368 32 32 50 74 r2455S2368N32 r2455S2400N32
private theorem r2455S2432N64 : Budget r2455Packed 2455 r2455Den 2432 64 127 := @join r2455Packed 2455 r2455Den 2432 32 32 91 36 r2455S2432N32 r2455S2464N32
private theorem r2455S2496N64 : Budget r2455Packed 2455 r2455Den 2496 64 145 := @join r2455Packed 2455 r2455Den 2496 32 32 61 84 r2455S2496N32 r2455S2528N32
private theorem r2455S2560N64 : Budget r2455Packed 2455 r2455Den 2560 64 316 := @join r2455Packed 2455 r2455Den 2560 32 32 111 205 r2455S2560N32 r2455S2592N32
private theorem r2455S2624N64 : Budget r2455Packed 2455 r2455Den 2624 64 812 := @join r2455Packed 2455 r2455Den 2624 32 32 345 467 r2455S2624N32 r2455S2656N32
private theorem r2455S2304N128 : Budget r2455Packed 2455 r2455Den 2304 128 128 := @join r2455Packed 2455 r2455Den 2304 64 64 4 124 r2455S2304N64 r2455S2368N64
private theorem r2455S2432N128 : Budget r2455Packed 2455 r2455Den 2432 128 272 := @join r2455Packed 2455 r2455Den 2432 64 64 127 145 r2455S2432N64 r2455S2496N64
private theorem r2455S2560N128 : Budget r2455Packed 2455 r2455Den 2560 128 1128 := @join r2455Packed 2455 r2455Den 2560 64 64 316 812 r2455S2560N64 r2455S2624N64
private theorem r2455S2304N256 : Budget r2455Packed 2455 r2455Den 2304 256 400 := @join r2455Packed 2455 r2455Den 2304 128 128 128 272 r2455S2304N128 r2455S2432N128
private theorem r2455S2560N148 : Budget r2455Packed 2455 r2455Den 2560 148 1134 := @join r2455Packed 2455 r2455Den 2560 128 20 1128 6 r2455S2560N128 r2455S2688N20
private theorem r2455S2304N404 : Budget r2455Packed 2455 r2455Den 2304 404 1534 := @join r2455Packed 2455 r2455Den 2304 256 148 400 1134 r2455S2304N256 r2455S2560N148
theorem r2455Part3 : Budget r2455Packed 2455 r2455Den 2304 404 1534 := r2455S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
