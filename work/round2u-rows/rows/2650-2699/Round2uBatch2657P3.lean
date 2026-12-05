import Round2uBatch2657Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2657G144 : Budget r2657Packed 2657 r2657Den 2304 16 1 := by decide +kernel
private theorem r2657G145 : Budget r2657Packed 2657 r2657Den 2320 16 1 := by decide +kernel
private theorem r2657G146 : Budget r2657Packed 2657 r2657Den 2336 16 1 := by decide +kernel
private theorem r2657G147 : Budget r2657Packed 2657 r2657Den 2352 16 1 := by decide +kernel
private theorem r2657G148 : Budget r2657Packed 2657 r2657Den 2368 16 2 := by decide +kernel
private theorem r2657G149 : Budget r2657Packed 2657 r2657Den 2384 16 35 := by decide +kernel
private theorem r2657G150 : Budget r2657Packed 2657 r2657Den 2400 16 22 := by decide +kernel
private theorem r2657G151 : Budget r2657Packed 2657 r2657Den 2416 16 30 := by decide +kernel
private theorem r2657G152 : Budget r2657Packed 2657 r2657Den 2432 16 34 := by decide +kernel
private theorem r2657G153 : Budget r2657Packed 2657 r2657Den 2448 16 22 := by decide +kernel
private theorem r2657G154 : Budget r2657Packed 2657 r2657Den 2464 16 13 := by decide +kernel
private theorem r2657G155 : Budget r2657Packed 2657 r2657Den 2480 16 14 := by decide +kernel
private theorem r2657G156 : Budget r2657Packed 2657 r2657Den 2496 16 20 := by decide +kernel
private theorem r2657G157 : Budget r2657Packed 2657 r2657Den 2512 16 28 := by decide +kernel
private theorem r2657G158 : Budget r2657Packed 2657 r2657Den 2528 16 27 := by decide +kernel
private theorem r2657G159 : Budget r2657Packed 2657 r2657Den 2544 16 45 := by decide +kernel
private theorem r2657G160 : Budget r2657Packed 2657 r2657Den 2560 16 49 := by decide +kernel
private theorem r2657G161 : Budget r2657Packed 2657 r2657Den 2576 16 43 := by decide +kernel
private theorem r2657G162 : Budget r2657Packed 2657 r2657Den 2592 16 71 := by decide +kernel
private theorem r2657G163 : Budget r2657Packed 2657 r2657Den 2608 16 86 := by decide +kernel
private theorem r2657G164 : Budget r2657Packed 2657 r2657Den 2624 16 57 := by decide +kernel
private theorem r2657G165 : Budget r2657Packed 2657 r2657Den 2640 16 81 := by decide +kernel
private theorem r2657G166 : Budget r2657Packed 2657 r2657Den 2656 16 308 := by decide +kernel
private theorem r2657G167 : Budget r2657Packed 2657 r2657Den 2672 16 231 := by decide +kernel
private theorem r2657G168 : Budget r2657Packed 2657 r2657Den 2688 16 4 := by decide +kernel
private theorem r2657G169 : Budget r2657Packed 2657 r2657Den 2704 4 0 := by decide +kernel
private theorem r2657S2304N32 : Budget r2657Packed 2657 r2657Den 2304 32 2 := @join r2657Packed 2657 r2657Den 2304 16 16 1 1 r2657G144 r2657G145
private theorem r2657S2336N32 : Budget r2657Packed 2657 r2657Den 2336 32 2 := @join r2657Packed 2657 r2657Den 2336 16 16 1 1 r2657G146 r2657G147
private theorem r2657S2368N32 : Budget r2657Packed 2657 r2657Den 2368 32 37 := @join r2657Packed 2657 r2657Den 2368 16 16 2 35 r2657G148 r2657G149
private theorem r2657S2400N32 : Budget r2657Packed 2657 r2657Den 2400 32 52 := @join r2657Packed 2657 r2657Den 2400 16 16 22 30 r2657G150 r2657G151
private theorem r2657S2432N32 : Budget r2657Packed 2657 r2657Den 2432 32 56 := @join r2657Packed 2657 r2657Den 2432 16 16 34 22 r2657G152 r2657G153
private theorem r2657S2464N32 : Budget r2657Packed 2657 r2657Den 2464 32 27 := @join r2657Packed 2657 r2657Den 2464 16 16 13 14 r2657G154 r2657G155
private theorem r2657S2496N32 : Budget r2657Packed 2657 r2657Den 2496 32 48 := @join r2657Packed 2657 r2657Den 2496 16 16 20 28 r2657G156 r2657G157
private theorem r2657S2528N32 : Budget r2657Packed 2657 r2657Den 2528 32 72 := @join r2657Packed 2657 r2657Den 2528 16 16 27 45 r2657G158 r2657G159
private theorem r2657S2560N32 : Budget r2657Packed 2657 r2657Den 2560 32 92 := @join r2657Packed 2657 r2657Den 2560 16 16 49 43 r2657G160 r2657G161
private theorem r2657S2592N32 : Budget r2657Packed 2657 r2657Den 2592 32 157 := @join r2657Packed 2657 r2657Den 2592 16 16 71 86 r2657G162 r2657G163
private theorem r2657S2624N32 : Budget r2657Packed 2657 r2657Den 2624 32 138 := @join r2657Packed 2657 r2657Den 2624 16 16 57 81 r2657G164 r2657G165
private theorem r2657S2656N32 : Budget r2657Packed 2657 r2657Den 2656 32 539 := @join r2657Packed 2657 r2657Den 2656 16 16 308 231 r2657G166 r2657G167
private theorem r2657S2688N20 : Budget r2657Packed 2657 r2657Den 2688 20 4 := @join r2657Packed 2657 r2657Den 2688 16 4 4 0 r2657G168 r2657G169
private theorem r2657S2304N64 : Budget r2657Packed 2657 r2657Den 2304 64 4 := @join r2657Packed 2657 r2657Den 2304 32 32 2 2 r2657S2304N32 r2657S2336N32
private theorem r2657S2368N64 : Budget r2657Packed 2657 r2657Den 2368 64 89 := @join r2657Packed 2657 r2657Den 2368 32 32 37 52 r2657S2368N32 r2657S2400N32
private theorem r2657S2432N64 : Budget r2657Packed 2657 r2657Den 2432 64 83 := @join r2657Packed 2657 r2657Den 2432 32 32 56 27 r2657S2432N32 r2657S2464N32
private theorem r2657S2496N64 : Budget r2657Packed 2657 r2657Den 2496 64 120 := @join r2657Packed 2657 r2657Den 2496 32 32 48 72 r2657S2496N32 r2657S2528N32
private theorem r2657S2560N64 : Budget r2657Packed 2657 r2657Den 2560 64 249 := @join r2657Packed 2657 r2657Den 2560 32 32 92 157 r2657S2560N32 r2657S2592N32
private theorem r2657S2624N64 : Budget r2657Packed 2657 r2657Den 2624 64 677 := @join r2657Packed 2657 r2657Den 2624 32 32 138 539 r2657S2624N32 r2657S2656N32
private theorem r2657S2304N128 : Budget r2657Packed 2657 r2657Den 2304 128 93 := @join r2657Packed 2657 r2657Den 2304 64 64 4 89 r2657S2304N64 r2657S2368N64
private theorem r2657S2432N128 : Budget r2657Packed 2657 r2657Den 2432 128 203 := @join r2657Packed 2657 r2657Den 2432 64 64 83 120 r2657S2432N64 r2657S2496N64
private theorem r2657S2560N128 : Budget r2657Packed 2657 r2657Den 2560 128 926 := @join r2657Packed 2657 r2657Den 2560 64 64 249 677 r2657S2560N64 r2657S2624N64
private theorem r2657S2304N256 : Budget r2657Packed 2657 r2657Den 2304 256 296 := @join r2657Packed 2657 r2657Den 2304 128 128 93 203 r2657S2304N128 r2657S2432N128
private theorem r2657S2560N148 : Budget r2657Packed 2657 r2657Den 2560 148 930 := @join r2657Packed 2657 r2657Den 2560 128 20 926 4 r2657S2560N128 r2657S2688N20
private theorem r2657S2304N404 : Budget r2657Packed 2657 r2657Den 2304 404 1226 := @join r2657Packed 2657 r2657Den 2304 256 148 296 930 r2657S2304N256 r2657S2560N148
theorem r2657Part3 : Budget r2657Packed 2657 r2657Den 2304 404 1226 := r2657S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
