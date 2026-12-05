import Round2uBatch2311Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2311G144 : Budget r2311Packed 2311 r2311Den 2304 16 33 := by decide +kernel
private theorem r2311G145 : Budget r2311Packed 2311 r2311Den 2320 16 16 := by decide +kernel
private theorem r2311G146 : Budget r2311Packed 2311 r2311Den 2336 16 7 := by decide +kernel
private theorem r2311G147 : Budget r2311Packed 2311 r2311Den 2352 16 4 := by decide +kernel
private theorem r2311G148 : Budget r2311Packed 2311 r2311Den 2368 16 3 := by decide +kernel
private theorem r2311G149 : Budget r2311Packed 2311 r2311Den 2384 16 2 := by decide +kernel
private theorem r2311G150 : Budget r2311Packed 2311 r2311Den 2400 16 2 := by decide +kernel
private theorem r2311G151 : Budget r2311Packed 2311 r2311Den 2416 16 2 := by decide +kernel
private theorem r2311G152 : Budget r2311Packed 2311 r2311Den 2432 16 1 := by decide +kernel
private theorem r2311G153 : Budget r2311Packed 2311 r2311Den 2448 16 1 := by decide +kernel
private theorem r2311G154 : Budget r2311Packed 2311 r2311Den 2464 16 1 := by decide +kernel
private theorem r2311G155 : Budget r2311Packed 2311 r2311Den 2480 16 1 := by decide +kernel
private theorem r2311G156 : Budget r2311Packed 2311 r2311Den 2496 16 2 := by decide +kernel
private theorem r2311G157 : Budget r2311Packed 2311 r2311Den 2512 16 2 := by decide +kernel
private theorem r2311G158 : Budget r2311Packed 2311 r2311Den 2528 16 1 := by decide +kernel
private theorem r2311G159 : Budget r2311Packed 2311 r2311Den 2544 16 4 := by decide +kernel
private theorem r2311G160 : Budget r2311Packed 2311 r2311Den 2560 16 4 := by decide +kernel
private theorem r2311G161 : Budget r2311Packed 2311 r2311Den 2576 16 4 := by decide +kernel
private theorem r2311G162 : Budget r2311Packed 2311 r2311Den 2592 16 7 := by decide +kernel
private theorem r2311G163 : Budget r2311Packed 2311 r2311Den 2608 16 5 := by decide +kernel
private theorem r2311G164 : Budget r2311Packed 2311 r2311Den 2624 16 3 := by decide +kernel
private theorem r2311G165 : Budget r2311Packed 2311 r2311Den 2640 16 6 := by decide +kernel
private theorem r2311G166 : Budget r2311Packed 2311 r2311Den 2656 16 6 := by decide +kernel
private theorem r2311G167 : Budget r2311Packed 2311 r2311Den 2672 16 6 := by decide +kernel
private theorem r2311G168 : Budget r2311Packed 2311 r2311Den 2688 16 1 := by decide +kernel
private theorem r2311G169 : Budget r2311Packed 2311 r2311Den 2704 4 0 := by decide +kernel
private theorem r2311S2304N32 : Budget r2311Packed 2311 r2311Den 2304 32 49 := @join r2311Packed 2311 r2311Den 2304 16 16 33 16 r2311G144 r2311G145
private theorem r2311S2336N32 : Budget r2311Packed 2311 r2311Den 2336 32 11 := @join r2311Packed 2311 r2311Den 2336 16 16 7 4 r2311G146 r2311G147
private theorem r2311S2368N32 : Budget r2311Packed 2311 r2311Den 2368 32 5 := @join r2311Packed 2311 r2311Den 2368 16 16 3 2 r2311G148 r2311G149
private theorem r2311S2400N32 : Budget r2311Packed 2311 r2311Den 2400 32 4 := @join r2311Packed 2311 r2311Den 2400 16 16 2 2 r2311G150 r2311G151
private theorem r2311S2432N32 : Budget r2311Packed 2311 r2311Den 2432 32 2 := @join r2311Packed 2311 r2311Den 2432 16 16 1 1 r2311G152 r2311G153
private theorem r2311S2464N32 : Budget r2311Packed 2311 r2311Den 2464 32 2 := @join r2311Packed 2311 r2311Den 2464 16 16 1 1 r2311G154 r2311G155
private theorem r2311S2496N32 : Budget r2311Packed 2311 r2311Den 2496 32 4 := @join r2311Packed 2311 r2311Den 2496 16 16 2 2 r2311G156 r2311G157
private theorem r2311S2528N32 : Budget r2311Packed 2311 r2311Den 2528 32 5 := @join r2311Packed 2311 r2311Den 2528 16 16 1 4 r2311G158 r2311G159
private theorem r2311S2560N32 : Budget r2311Packed 2311 r2311Den 2560 32 8 := @join r2311Packed 2311 r2311Den 2560 16 16 4 4 r2311G160 r2311G161
private theorem r2311S2592N32 : Budget r2311Packed 2311 r2311Den 2592 32 12 := @join r2311Packed 2311 r2311Den 2592 16 16 7 5 r2311G162 r2311G163
private theorem r2311S2624N32 : Budget r2311Packed 2311 r2311Den 2624 32 9 := @join r2311Packed 2311 r2311Den 2624 16 16 3 6 r2311G164 r2311G165
private theorem r2311S2656N32 : Budget r2311Packed 2311 r2311Den 2656 32 12 := @join r2311Packed 2311 r2311Den 2656 16 16 6 6 r2311G166 r2311G167
private theorem r2311S2688N20 : Budget r2311Packed 2311 r2311Den 2688 20 1 := @join r2311Packed 2311 r2311Den 2688 16 4 1 0 r2311G168 r2311G169
private theorem r2311S2304N64 : Budget r2311Packed 2311 r2311Den 2304 64 60 := @join r2311Packed 2311 r2311Den 2304 32 32 49 11 r2311S2304N32 r2311S2336N32
private theorem r2311S2368N64 : Budget r2311Packed 2311 r2311Den 2368 64 9 := @join r2311Packed 2311 r2311Den 2368 32 32 5 4 r2311S2368N32 r2311S2400N32
private theorem r2311S2432N64 : Budget r2311Packed 2311 r2311Den 2432 64 4 := @join r2311Packed 2311 r2311Den 2432 32 32 2 2 r2311S2432N32 r2311S2464N32
private theorem r2311S2496N64 : Budget r2311Packed 2311 r2311Den 2496 64 9 := @join r2311Packed 2311 r2311Den 2496 32 32 4 5 r2311S2496N32 r2311S2528N32
private theorem r2311S2560N64 : Budget r2311Packed 2311 r2311Den 2560 64 20 := @join r2311Packed 2311 r2311Den 2560 32 32 8 12 r2311S2560N32 r2311S2592N32
private theorem r2311S2624N64 : Budget r2311Packed 2311 r2311Den 2624 64 21 := @join r2311Packed 2311 r2311Den 2624 32 32 9 12 r2311S2624N32 r2311S2656N32
private theorem r2311S2304N128 : Budget r2311Packed 2311 r2311Den 2304 128 69 := @join r2311Packed 2311 r2311Den 2304 64 64 60 9 r2311S2304N64 r2311S2368N64
private theorem r2311S2432N128 : Budget r2311Packed 2311 r2311Den 2432 128 13 := @join r2311Packed 2311 r2311Den 2432 64 64 4 9 r2311S2432N64 r2311S2496N64
private theorem r2311S2560N128 : Budget r2311Packed 2311 r2311Den 2560 128 41 := @join r2311Packed 2311 r2311Den 2560 64 64 20 21 r2311S2560N64 r2311S2624N64
private theorem r2311S2304N256 : Budget r2311Packed 2311 r2311Den 2304 256 82 := @join r2311Packed 2311 r2311Den 2304 128 128 69 13 r2311S2304N128 r2311S2432N128
private theorem r2311S2560N148 : Budget r2311Packed 2311 r2311Den 2560 148 42 := @join r2311Packed 2311 r2311Den 2560 128 20 41 1 r2311S2560N128 r2311S2688N20
private theorem r2311S2304N404 : Budget r2311Packed 2311 r2311Den 2304 404 124 := @join r2311Packed 2311 r2311Den 2304 256 148 82 42 r2311S2304N256 r2311S2560N148
theorem r2311Part3 : Budget r2311Packed 2311 r2311Den 2304 404 124 := r2311S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
