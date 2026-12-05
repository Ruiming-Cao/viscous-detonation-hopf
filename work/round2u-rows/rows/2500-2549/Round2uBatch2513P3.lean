import Round2uBatch2513Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2513G144 : Budget r2513Packed 2513 r2513Den 2304 16 1 := by decide +kernel
private theorem r2513G145 : Budget r2513Packed 2513 r2513Den 2320 16 1 := by decide +kernel
private theorem r2513G146 : Budget r2513Packed 2513 r2513Den 2336 16 1 := by decide +kernel
private theorem r2513G147 : Budget r2513Packed 2513 r2513Den 2352 16 1 := by decide +kernel
private theorem r2513G148 : Budget r2513Packed 2513 r2513Den 2368 16 2 := by decide +kernel
private theorem r2513G149 : Budget r2513Packed 2513 r2513Den 2384 16 112 := by decide +kernel
private theorem r2513G150 : Budget r2513Packed 2513 r2513Den 2400 16 72 := by decide +kernel
private theorem r2513G151 : Budget r2513Packed 2513 r2513Den 2416 16 96 := by decide +kernel
private theorem r2513G152 : Budget r2513Packed 2513 r2513Den 2432 16 41 := by decide +kernel
private theorem r2513G153 : Budget r2513Packed 2513 r2513Den 2448 16 63 := by decide +kernel
private theorem r2513G154 : Budget r2513Packed 2513 r2513Den 2464 16 48 := by decide +kernel
private theorem r2513G155 : Budget r2513Packed 2513 r2513Den 2480 16 66 := by decide +kernel
private theorem r2513G156 : Budget r2513Packed 2513 r2513Den 2496 16 53 := by decide +kernel
private theorem r2513G157 : Budget r2513Packed 2513 r2513Den 2512 16 71 := by decide +kernel
private theorem r2513G158 : Budget r2513Packed 2513 r2513Den 2528 16 57 := by decide +kernel
private theorem r2513G159 : Budget r2513Packed 2513 r2513Den 2544 16 136 := by decide +kernel
private theorem r2513G160 : Budget r2513Packed 2513 r2513Den 2560 16 111 := by decide +kernel
private theorem r2513G161 : Budget r2513Packed 2513 r2513Den 2576 16 104 := by decide +kernel
private theorem r2513G162 : Budget r2513Packed 2513 r2513Den 2592 16 255 := by decide +kernel
private theorem r2513G163 : Budget r2513Packed 2513 r2513Den 2608 16 386 := by decide +kernel
private theorem r2513G164 : Budget r2513Packed 2513 r2513Den 2624 16 321 := by decide +kernel
private theorem r2513G165 : Budget r2513Packed 2513 r2513Den 2640 16 396 := by decide +kernel
private theorem r2513G166 : Budget r2513Packed 2513 r2513Den 2656 16 361 := by decide +kernel
private theorem r2513G167 : Budget r2513Packed 2513 r2513Den 2672 16 786 := by decide +kernel
private theorem r2513G168 : Budget r2513Packed 2513 r2513Den 2688 16 13 := by decide +kernel
private theorem r2513G169 : Budget r2513Packed 2513 r2513Den 2704 4 0 := by decide +kernel
private theorem r2513S2304N32 : Budget r2513Packed 2513 r2513Den 2304 32 2 := @join r2513Packed 2513 r2513Den 2304 16 16 1 1 r2513G144 r2513G145
private theorem r2513S2336N32 : Budget r2513Packed 2513 r2513Den 2336 32 2 := @join r2513Packed 2513 r2513Den 2336 16 16 1 1 r2513G146 r2513G147
private theorem r2513S2368N32 : Budget r2513Packed 2513 r2513Den 2368 32 114 := @join r2513Packed 2513 r2513Den 2368 16 16 2 112 r2513G148 r2513G149
private theorem r2513S2400N32 : Budget r2513Packed 2513 r2513Den 2400 32 168 := @join r2513Packed 2513 r2513Den 2400 16 16 72 96 r2513G150 r2513G151
private theorem r2513S2432N32 : Budget r2513Packed 2513 r2513Den 2432 32 104 := @join r2513Packed 2513 r2513Den 2432 16 16 41 63 r2513G152 r2513G153
private theorem r2513S2464N32 : Budget r2513Packed 2513 r2513Den 2464 32 114 := @join r2513Packed 2513 r2513Den 2464 16 16 48 66 r2513G154 r2513G155
private theorem r2513S2496N32 : Budget r2513Packed 2513 r2513Den 2496 32 124 := @join r2513Packed 2513 r2513Den 2496 16 16 53 71 r2513G156 r2513G157
private theorem r2513S2528N32 : Budget r2513Packed 2513 r2513Den 2528 32 193 := @join r2513Packed 2513 r2513Den 2528 16 16 57 136 r2513G158 r2513G159
private theorem r2513S2560N32 : Budget r2513Packed 2513 r2513Den 2560 32 215 := @join r2513Packed 2513 r2513Den 2560 16 16 111 104 r2513G160 r2513G161
private theorem r2513S2592N32 : Budget r2513Packed 2513 r2513Den 2592 32 641 := @join r2513Packed 2513 r2513Den 2592 16 16 255 386 r2513G162 r2513G163
private theorem r2513S2624N32 : Budget r2513Packed 2513 r2513Den 2624 32 717 := @join r2513Packed 2513 r2513Den 2624 16 16 321 396 r2513G164 r2513G165
private theorem r2513S2656N32 : Budget r2513Packed 2513 r2513Den 2656 32 1147 := @join r2513Packed 2513 r2513Den 2656 16 16 361 786 r2513G166 r2513G167
private theorem r2513S2688N20 : Budget r2513Packed 2513 r2513Den 2688 20 13 := @join r2513Packed 2513 r2513Den 2688 16 4 13 0 r2513G168 r2513G169
private theorem r2513S2304N64 : Budget r2513Packed 2513 r2513Den 2304 64 4 := @join r2513Packed 2513 r2513Den 2304 32 32 2 2 r2513S2304N32 r2513S2336N32
private theorem r2513S2368N64 : Budget r2513Packed 2513 r2513Den 2368 64 282 := @join r2513Packed 2513 r2513Den 2368 32 32 114 168 r2513S2368N32 r2513S2400N32
private theorem r2513S2432N64 : Budget r2513Packed 2513 r2513Den 2432 64 218 := @join r2513Packed 2513 r2513Den 2432 32 32 104 114 r2513S2432N32 r2513S2464N32
private theorem r2513S2496N64 : Budget r2513Packed 2513 r2513Den 2496 64 317 := @join r2513Packed 2513 r2513Den 2496 32 32 124 193 r2513S2496N32 r2513S2528N32
private theorem r2513S2560N64 : Budget r2513Packed 2513 r2513Den 2560 64 856 := @join r2513Packed 2513 r2513Den 2560 32 32 215 641 r2513S2560N32 r2513S2592N32
private theorem r2513S2624N64 : Budget r2513Packed 2513 r2513Den 2624 64 1864 := @join r2513Packed 2513 r2513Den 2624 32 32 717 1147 r2513S2624N32 r2513S2656N32
private theorem r2513S2304N128 : Budget r2513Packed 2513 r2513Den 2304 128 286 := @join r2513Packed 2513 r2513Den 2304 64 64 4 282 r2513S2304N64 r2513S2368N64
private theorem r2513S2432N128 : Budget r2513Packed 2513 r2513Den 2432 128 535 := @join r2513Packed 2513 r2513Den 2432 64 64 218 317 r2513S2432N64 r2513S2496N64
private theorem r2513S2560N128 : Budget r2513Packed 2513 r2513Den 2560 128 2720 := @join r2513Packed 2513 r2513Den 2560 64 64 856 1864 r2513S2560N64 r2513S2624N64
private theorem r2513S2304N256 : Budget r2513Packed 2513 r2513Den 2304 256 821 := @join r2513Packed 2513 r2513Den 2304 128 128 286 535 r2513S2304N128 r2513S2432N128
private theorem r2513S2560N148 : Budget r2513Packed 2513 r2513Den 2560 148 2733 := @join r2513Packed 2513 r2513Den 2560 128 20 2720 13 r2513S2560N128 r2513S2688N20
private theorem r2513S2304N404 : Budget r2513Packed 2513 r2513Den 2304 404 3554 := @join r2513Packed 2513 r2513Den 2304 256 148 821 2733 r2513S2304N256 r2513S2560N148
theorem r2513Part3 : Budget r2513Packed 2513 r2513Den 2304 404 3554 := r2513S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
