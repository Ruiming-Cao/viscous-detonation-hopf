import Round2uBatch1311Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1311G144 : Budget r1311Packed 1311 r1311Den 2304 16 1 := by decide +kernel
private theorem r1311G145 : Budget r1311Packed 1311 r1311Den 2320 16 1 := by decide +kernel
private theorem r1311G146 : Budget r1311Packed 1311 r1311Den 2336 16 1 := by decide +kernel
private theorem r1311G147 : Budget r1311Packed 1311 r1311Den 2352 16 1 := by decide +kernel
private theorem r1311G148 : Budget r1311Packed 1311 r1311Den 2368 16 1 := by decide +kernel
private theorem r1311G149 : Budget r1311Packed 1311 r1311Den 2384 16 1 := by decide +kernel
private theorem r1311G150 : Budget r1311Packed 1311 r1311Den 2400 16 1 := by decide +kernel
private theorem r1311G151 : Budget r1311Packed 1311 r1311Den 2416 16 1 := by decide +kernel
private theorem r1311G152 : Budget r1311Packed 1311 r1311Den 2432 16 1 := by decide +kernel
private theorem r1311G153 : Budget r1311Packed 1311 r1311Den 2448 16 1 := by decide +kernel
private theorem r1311G154 : Budget r1311Packed 1311 r1311Den 2464 16 1 := by decide +kernel
private theorem r1311G155 : Budget r1311Packed 1311 r1311Den 2480 16 1 := by decide +kernel
private theorem r1311G156 : Budget r1311Packed 1311 r1311Den 2496 16 1 := by decide +kernel
private theorem r1311G157 : Budget r1311Packed 1311 r1311Den 2512 16 1 := by decide +kernel
private theorem r1311G158 : Budget r1311Packed 1311 r1311Den 2528 16 1 := by decide +kernel
private theorem r1311G159 : Budget r1311Packed 1311 r1311Den 2544 16 1 := by decide +kernel
private theorem r1311G160 : Budget r1311Packed 1311 r1311Den 2560 16 1 := by decide +kernel
private theorem r1311G161 : Budget r1311Packed 1311 r1311Den 2576 16 1 := by decide +kernel
private theorem r1311G162 : Budget r1311Packed 1311 r1311Den 2592 16 1 := by decide +kernel
private theorem r1311G163 : Budget r1311Packed 1311 r1311Den 2608 16 1 := by decide +kernel
private theorem r1311G164 : Budget r1311Packed 1311 r1311Den 2624 16 1 := by decide +kernel
private theorem r1311G165 : Budget r1311Packed 1311 r1311Den 2640 16 1 := by decide +kernel
private theorem r1311G166 : Budget r1311Packed 1311 r1311Den 2656 16 1 := by decide +kernel
private theorem r1311G167 : Budget r1311Packed 1311 r1311Den 2672 16 1 := by decide +kernel
private theorem r1311G168 : Budget r1311Packed 1311 r1311Den 2688 16 1 := by decide +kernel
private theorem r1311G169 : Budget r1311Packed 1311 r1311Den 2704 4 0 := by decide +kernel
private theorem r1311S2304N32 : Budget r1311Packed 1311 r1311Den 2304 32 2 := @join r1311Packed 1311 r1311Den 2304 16 16 1 1 r1311G144 r1311G145
private theorem r1311S2336N32 : Budget r1311Packed 1311 r1311Den 2336 32 2 := @join r1311Packed 1311 r1311Den 2336 16 16 1 1 r1311G146 r1311G147
private theorem r1311S2368N32 : Budget r1311Packed 1311 r1311Den 2368 32 2 := @join r1311Packed 1311 r1311Den 2368 16 16 1 1 r1311G148 r1311G149
private theorem r1311S2400N32 : Budget r1311Packed 1311 r1311Den 2400 32 2 := @join r1311Packed 1311 r1311Den 2400 16 16 1 1 r1311G150 r1311G151
private theorem r1311S2432N32 : Budget r1311Packed 1311 r1311Den 2432 32 2 := @join r1311Packed 1311 r1311Den 2432 16 16 1 1 r1311G152 r1311G153
private theorem r1311S2464N32 : Budget r1311Packed 1311 r1311Den 2464 32 2 := @join r1311Packed 1311 r1311Den 2464 16 16 1 1 r1311G154 r1311G155
private theorem r1311S2496N32 : Budget r1311Packed 1311 r1311Den 2496 32 2 := @join r1311Packed 1311 r1311Den 2496 16 16 1 1 r1311G156 r1311G157
private theorem r1311S2528N32 : Budget r1311Packed 1311 r1311Den 2528 32 2 := @join r1311Packed 1311 r1311Den 2528 16 16 1 1 r1311G158 r1311G159
private theorem r1311S2560N32 : Budget r1311Packed 1311 r1311Den 2560 32 2 := @join r1311Packed 1311 r1311Den 2560 16 16 1 1 r1311G160 r1311G161
private theorem r1311S2592N32 : Budget r1311Packed 1311 r1311Den 2592 32 2 := @join r1311Packed 1311 r1311Den 2592 16 16 1 1 r1311G162 r1311G163
private theorem r1311S2624N32 : Budget r1311Packed 1311 r1311Den 2624 32 2 := @join r1311Packed 1311 r1311Den 2624 16 16 1 1 r1311G164 r1311G165
private theorem r1311S2656N32 : Budget r1311Packed 1311 r1311Den 2656 32 2 := @join r1311Packed 1311 r1311Den 2656 16 16 1 1 r1311G166 r1311G167
private theorem r1311S2688N20 : Budget r1311Packed 1311 r1311Den 2688 20 1 := @join r1311Packed 1311 r1311Den 2688 16 4 1 0 r1311G168 r1311G169
private theorem r1311S2304N64 : Budget r1311Packed 1311 r1311Den 2304 64 4 := @join r1311Packed 1311 r1311Den 2304 32 32 2 2 r1311S2304N32 r1311S2336N32
private theorem r1311S2368N64 : Budget r1311Packed 1311 r1311Den 2368 64 4 := @join r1311Packed 1311 r1311Den 2368 32 32 2 2 r1311S2368N32 r1311S2400N32
private theorem r1311S2432N64 : Budget r1311Packed 1311 r1311Den 2432 64 4 := @join r1311Packed 1311 r1311Den 2432 32 32 2 2 r1311S2432N32 r1311S2464N32
private theorem r1311S2496N64 : Budget r1311Packed 1311 r1311Den 2496 64 4 := @join r1311Packed 1311 r1311Den 2496 32 32 2 2 r1311S2496N32 r1311S2528N32
private theorem r1311S2560N64 : Budget r1311Packed 1311 r1311Den 2560 64 4 := @join r1311Packed 1311 r1311Den 2560 32 32 2 2 r1311S2560N32 r1311S2592N32
private theorem r1311S2624N64 : Budget r1311Packed 1311 r1311Den 2624 64 4 := @join r1311Packed 1311 r1311Den 2624 32 32 2 2 r1311S2624N32 r1311S2656N32
private theorem r1311S2304N128 : Budget r1311Packed 1311 r1311Den 2304 128 8 := @join r1311Packed 1311 r1311Den 2304 64 64 4 4 r1311S2304N64 r1311S2368N64
private theorem r1311S2432N128 : Budget r1311Packed 1311 r1311Den 2432 128 8 := @join r1311Packed 1311 r1311Den 2432 64 64 4 4 r1311S2432N64 r1311S2496N64
private theorem r1311S2560N128 : Budget r1311Packed 1311 r1311Den 2560 128 8 := @join r1311Packed 1311 r1311Den 2560 64 64 4 4 r1311S2560N64 r1311S2624N64
private theorem r1311S2304N256 : Budget r1311Packed 1311 r1311Den 2304 256 16 := @join r1311Packed 1311 r1311Den 2304 128 128 8 8 r1311S2304N128 r1311S2432N128
private theorem r1311S2560N148 : Budget r1311Packed 1311 r1311Den 2560 148 9 := @join r1311Packed 1311 r1311Den 2560 128 20 8 1 r1311S2560N128 r1311S2688N20
private theorem r1311S2304N404 : Budget r1311Packed 1311 r1311Den 2304 404 25 := @join r1311Packed 1311 r1311Den 2304 256 148 16 9 r1311S2304N256 r1311S2560N148
theorem r1311Part3 : Budget r1311Packed 1311 r1311Den 2304 404 25 := r1311S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
