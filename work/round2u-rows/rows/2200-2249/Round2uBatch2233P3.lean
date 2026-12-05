import Round2uBatch2233Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2233G144 : Budget r2233Packed 2233 r2233Den 2304 16 3 := by decide +kernel
private theorem r2233G145 : Budget r2233Packed 2233 r2233Den 2320 16 4 := by decide +kernel
private theorem r2233G146 : Budget r2233Packed 2233 r2233Den 2336 16 2 := by decide +kernel
private theorem r2233G147 : Budget r2233Packed 2233 r2233Den 2352 16 1 := by decide +kernel
private theorem r2233G148 : Budget r2233Packed 2233 r2233Den 2368 16 2 := by decide +kernel
private theorem r2233G149 : Budget r2233Packed 2233 r2233Den 2384 16 1 := by decide +kernel
private theorem r2233G150 : Budget r2233Packed 2233 r2233Den 2400 16 1 := by decide +kernel
private theorem r2233G151 : Budget r2233Packed 2233 r2233Den 2416 16 1 := by decide +kernel
private theorem r2233G152 : Budget r2233Packed 2233 r2233Den 2432 16 1 := by decide +kernel
private theorem r2233G153 : Budget r2233Packed 2233 r2233Den 2448 16 1 := by decide +kernel
private theorem r2233G154 : Budget r2233Packed 2233 r2233Den 2464 16 1 := by decide +kernel
private theorem r2233G155 : Budget r2233Packed 2233 r2233Den 2480 16 1 := by decide +kernel
private theorem r2233G156 : Budget r2233Packed 2233 r2233Den 2496 16 1 := by decide +kernel
private theorem r2233G157 : Budget r2233Packed 2233 r2233Den 2512 16 1 := by decide +kernel
private theorem r2233G158 : Budget r2233Packed 2233 r2233Den 2528 16 1 := by decide +kernel
private theorem r2233G159 : Budget r2233Packed 2233 r2233Den 2544 16 1 := by decide +kernel
private theorem r2233G160 : Budget r2233Packed 2233 r2233Den 2560 16 1 := by decide +kernel
private theorem r2233G161 : Budget r2233Packed 2233 r2233Den 2576 16 1 := by decide +kernel
private theorem r2233G162 : Budget r2233Packed 2233 r2233Den 2592 16 1 := by decide +kernel
private theorem r2233G163 : Budget r2233Packed 2233 r2233Den 2608 16 2 := by decide +kernel
private theorem r2233G164 : Budget r2233Packed 2233 r2233Den 2624 16 2 := by decide +kernel
private theorem r2233G165 : Budget r2233Packed 2233 r2233Den 2640 16 2 := by decide +kernel
private theorem r2233G166 : Budget r2233Packed 2233 r2233Den 2656 16 2 := by decide +kernel
private theorem r2233G167 : Budget r2233Packed 2233 r2233Den 2672 16 3 := by decide +kernel
private theorem r2233G168 : Budget r2233Packed 2233 r2233Den 2688 16 1 := by decide +kernel
private theorem r2233G169 : Budget r2233Packed 2233 r2233Den 2704 4 0 := by decide +kernel
private theorem r2233S2304N32 : Budget r2233Packed 2233 r2233Den 2304 32 7 := @join r2233Packed 2233 r2233Den 2304 16 16 3 4 r2233G144 r2233G145
private theorem r2233S2336N32 : Budget r2233Packed 2233 r2233Den 2336 32 3 := @join r2233Packed 2233 r2233Den 2336 16 16 2 1 r2233G146 r2233G147
private theorem r2233S2368N32 : Budget r2233Packed 2233 r2233Den 2368 32 3 := @join r2233Packed 2233 r2233Den 2368 16 16 2 1 r2233G148 r2233G149
private theorem r2233S2400N32 : Budget r2233Packed 2233 r2233Den 2400 32 2 := @join r2233Packed 2233 r2233Den 2400 16 16 1 1 r2233G150 r2233G151
private theorem r2233S2432N32 : Budget r2233Packed 2233 r2233Den 2432 32 2 := @join r2233Packed 2233 r2233Den 2432 16 16 1 1 r2233G152 r2233G153
private theorem r2233S2464N32 : Budget r2233Packed 2233 r2233Den 2464 32 2 := @join r2233Packed 2233 r2233Den 2464 16 16 1 1 r2233G154 r2233G155
private theorem r2233S2496N32 : Budget r2233Packed 2233 r2233Den 2496 32 2 := @join r2233Packed 2233 r2233Den 2496 16 16 1 1 r2233G156 r2233G157
private theorem r2233S2528N32 : Budget r2233Packed 2233 r2233Den 2528 32 2 := @join r2233Packed 2233 r2233Den 2528 16 16 1 1 r2233G158 r2233G159
private theorem r2233S2560N32 : Budget r2233Packed 2233 r2233Den 2560 32 2 := @join r2233Packed 2233 r2233Den 2560 16 16 1 1 r2233G160 r2233G161
private theorem r2233S2592N32 : Budget r2233Packed 2233 r2233Den 2592 32 3 := @join r2233Packed 2233 r2233Den 2592 16 16 1 2 r2233G162 r2233G163
private theorem r2233S2624N32 : Budget r2233Packed 2233 r2233Den 2624 32 4 := @join r2233Packed 2233 r2233Den 2624 16 16 2 2 r2233G164 r2233G165
private theorem r2233S2656N32 : Budget r2233Packed 2233 r2233Den 2656 32 5 := @join r2233Packed 2233 r2233Den 2656 16 16 2 3 r2233G166 r2233G167
private theorem r2233S2688N20 : Budget r2233Packed 2233 r2233Den 2688 20 1 := @join r2233Packed 2233 r2233Den 2688 16 4 1 0 r2233G168 r2233G169
private theorem r2233S2304N64 : Budget r2233Packed 2233 r2233Den 2304 64 10 := @join r2233Packed 2233 r2233Den 2304 32 32 7 3 r2233S2304N32 r2233S2336N32
private theorem r2233S2368N64 : Budget r2233Packed 2233 r2233Den 2368 64 5 := @join r2233Packed 2233 r2233Den 2368 32 32 3 2 r2233S2368N32 r2233S2400N32
private theorem r2233S2432N64 : Budget r2233Packed 2233 r2233Den 2432 64 4 := @join r2233Packed 2233 r2233Den 2432 32 32 2 2 r2233S2432N32 r2233S2464N32
private theorem r2233S2496N64 : Budget r2233Packed 2233 r2233Den 2496 64 4 := @join r2233Packed 2233 r2233Den 2496 32 32 2 2 r2233S2496N32 r2233S2528N32
private theorem r2233S2560N64 : Budget r2233Packed 2233 r2233Den 2560 64 5 := @join r2233Packed 2233 r2233Den 2560 32 32 2 3 r2233S2560N32 r2233S2592N32
private theorem r2233S2624N64 : Budget r2233Packed 2233 r2233Den 2624 64 9 := @join r2233Packed 2233 r2233Den 2624 32 32 4 5 r2233S2624N32 r2233S2656N32
private theorem r2233S2304N128 : Budget r2233Packed 2233 r2233Den 2304 128 15 := @join r2233Packed 2233 r2233Den 2304 64 64 10 5 r2233S2304N64 r2233S2368N64
private theorem r2233S2432N128 : Budget r2233Packed 2233 r2233Den 2432 128 8 := @join r2233Packed 2233 r2233Den 2432 64 64 4 4 r2233S2432N64 r2233S2496N64
private theorem r2233S2560N128 : Budget r2233Packed 2233 r2233Den 2560 128 14 := @join r2233Packed 2233 r2233Den 2560 64 64 5 9 r2233S2560N64 r2233S2624N64
private theorem r2233S2304N256 : Budget r2233Packed 2233 r2233Den 2304 256 23 := @join r2233Packed 2233 r2233Den 2304 128 128 15 8 r2233S2304N128 r2233S2432N128
private theorem r2233S2560N148 : Budget r2233Packed 2233 r2233Den 2560 148 15 := @join r2233Packed 2233 r2233Den 2560 128 20 14 1 r2233S2560N128 r2233S2688N20
private theorem r2233S2304N404 : Budget r2233Packed 2233 r2233Den 2304 404 38 := @join r2233Packed 2233 r2233Den 2304 256 148 23 15 r2233S2304N256 r2233S2560N148
theorem r2233Part3 : Budget r2233Packed 2233 r2233Den 2304 404 38 := r2233S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
