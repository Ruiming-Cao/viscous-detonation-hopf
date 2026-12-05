import Round2uBatch2234Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2234G144 : Budget r2234Packed 2234 r2234Den 2304 16 8 := by decide +kernel
private theorem r2234G145 : Budget r2234Packed 2234 r2234Den 2320 16 5 := by decide +kernel
private theorem r2234G146 : Budget r2234Packed 2234 r2234Den 2336 16 2 := by decide +kernel
private theorem r2234G147 : Budget r2234Packed 2234 r2234Den 2352 16 2 := by decide +kernel
private theorem r2234G148 : Budget r2234Packed 2234 r2234Den 2368 16 2 := by decide +kernel
private theorem r2234G149 : Budget r2234Packed 2234 r2234Den 2384 16 1 := by decide +kernel
private theorem r2234G150 : Budget r2234Packed 2234 r2234Den 2400 16 1 := by decide +kernel
private theorem r2234G151 : Budget r2234Packed 2234 r2234Den 2416 16 1 := by decide +kernel
private theorem r2234G152 : Budget r2234Packed 2234 r2234Den 2432 16 1 := by decide +kernel
private theorem r2234G153 : Budget r2234Packed 2234 r2234Den 2448 16 1 := by decide +kernel
private theorem r2234G154 : Budget r2234Packed 2234 r2234Den 2464 16 1 := by decide +kernel
private theorem r2234G155 : Budget r2234Packed 2234 r2234Den 2480 16 1 := by decide +kernel
private theorem r2234G156 : Budget r2234Packed 2234 r2234Den 2496 16 1 := by decide +kernel
private theorem r2234G157 : Budget r2234Packed 2234 r2234Den 2512 16 1 := by decide +kernel
private theorem r2234G158 : Budget r2234Packed 2234 r2234Den 2528 16 1 := by decide +kernel
private theorem r2234G159 : Budget r2234Packed 2234 r2234Den 2544 16 1 := by decide +kernel
private theorem r2234G160 : Budget r2234Packed 2234 r2234Den 2560 16 2 := by decide +kernel
private theorem r2234G161 : Budget r2234Packed 2234 r2234Den 2576 16 1 := by decide +kernel
private theorem r2234G162 : Budget r2234Packed 2234 r2234Den 2592 16 2 := by decide +kernel
private theorem r2234G163 : Budget r2234Packed 2234 r2234Den 2608 16 2 := by decide +kernel
private theorem r2234G164 : Budget r2234Packed 2234 r2234Den 2624 16 3 := by decide +kernel
private theorem r2234G165 : Budget r2234Packed 2234 r2234Den 2640 16 4 := by decide +kernel
private theorem r2234G166 : Budget r2234Packed 2234 r2234Den 2656 16 6 := by decide +kernel
private theorem r2234G167 : Budget r2234Packed 2234 r2234Den 2672 16 3 := by decide +kernel
private theorem r2234G168 : Budget r2234Packed 2234 r2234Den 2688 16 1 := by decide +kernel
private theorem r2234G169 : Budget r2234Packed 2234 r2234Den 2704 4 0 := by decide +kernel
private theorem r2234S2304N32 : Budget r2234Packed 2234 r2234Den 2304 32 13 := @join r2234Packed 2234 r2234Den 2304 16 16 8 5 r2234G144 r2234G145
private theorem r2234S2336N32 : Budget r2234Packed 2234 r2234Den 2336 32 4 := @join r2234Packed 2234 r2234Den 2336 16 16 2 2 r2234G146 r2234G147
private theorem r2234S2368N32 : Budget r2234Packed 2234 r2234Den 2368 32 3 := @join r2234Packed 2234 r2234Den 2368 16 16 2 1 r2234G148 r2234G149
private theorem r2234S2400N32 : Budget r2234Packed 2234 r2234Den 2400 32 2 := @join r2234Packed 2234 r2234Den 2400 16 16 1 1 r2234G150 r2234G151
private theorem r2234S2432N32 : Budget r2234Packed 2234 r2234Den 2432 32 2 := @join r2234Packed 2234 r2234Den 2432 16 16 1 1 r2234G152 r2234G153
private theorem r2234S2464N32 : Budget r2234Packed 2234 r2234Den 2464 32 2 := @join r2234Packed 2234 r2234Den 2464 16 16 1 1 r2234G154 r2234G155
private theorem r2234S2496N32 : Budget r2234Packed 2234 r2234Den 2496 32 2 := @join r2234Packed 2234 r2234Den 2496 16 16 1 1 r2234G156 r2234G157
private theorem r2234S2528N32 : Budget r2234Packed 2234 r2234Den 2528 32 2 := @join r2234Packed 2234 r2234Den 2528 16 16 1 1 r2234G158 r2234G159
private theorem r2234S2560N32 : Budget r2234Packed 2234 r2234Den 2560 32 3 := @join r2234Packed 2234 r2234Den 2560 16 16 2 1 r2234G160 r2234G161
private theorem r2234S2592N32 : Budget r2234Packed 2234 r2234Den 2592 32 4 := @join r2234Packed 2234 r2234Den 2592 16 16 2 2 r2234G162 r2234G163
private theorem r2234S2624N32 : Budget r2234Packed 2234 r2234Den 2624 32 7 := @join r2234Packed 2234 r2234Den 2624 16 16 3 4 r2234G164 r2234G165
private theorem r2234S2656N32 : Budget r2234Packed 2234 r2234Den 2656 32 9 := @join r2234Packed 2234 r2234Den 2656 16 16 6 3 r2234G166 r2234G167
private theorem r2234S2688N20 : Budget r2234Packed 2234 r2234Den 2688 20 1 := @join r2234Packed 2234 r2234Den 2688 16 4 1 0 r2234G168 r2234G169
private theorem r2234S2304N64 : Budget r2234Packed 2234 r2234Den 2304 64 17 := @join r2234Packed 2234 r2234Den 2304 32 32 13 4 r2234S2304N32 r2234S2336N32
private theorem r2234S2368N64 : Budget r2234Packed 2234 r2234Den 2368 64 5 := @join r2234Packed 2234 r2234Den 2368 32 32 3 2 r2234S2368N32 r2234S2400N32
private theorem r2234S2432N64 : Budget r2234Packed 2234 r2234Den 2432 64 4 := @join r2234Packed 2234 r2234Den 2432 32 32 2 2 r2234S2432N32 r2234S2464N32
private theorem r2234S2496N64 : Budget r2234Packed 2234 r2234Den 2496 64 4 := @join r2234Packed 2234 r2234Den 2496 32 32 2 2 r2234S2496N32 r2234S2528N32
private theorem r2234S2560N64 : Budget r2234Packed 2234 r2234Den 2560 64 7 := @join r2234Packed 2234 r2234Den 2560 32 32 3 4 r2234S2560N32 r2234S2592N32
private theorem r2234S2624N64 : Budget r2234Packed 2234 r2234Den 2624 64 16 := @join r2234Packed 2234 r2234Den 2624 32 32 7 9 r2234S2624N32 r2234S2656N32
private theorem r2234S2304N128 : Budget r2234Packed 2234 r2234Den 2304 128 22 := @join r2234Packed 2234 r2234Den 2304 64 64 17 5 r2234S2304N64 r2234S2368N64
private theorem r2234S2432N128 : Budget r2234Packed 2234 r2234Den 2432 128 8 := @join r2234Packed 2234 r2234Den 2432 64 64 4 4 r2234S2432N64 r2234S2496N64
private theorem r2234S2560N128 : Budget r2234Packed 2234 r2234Den 2560 128 23 := @join r2234Packed 2234 r2234Den 2560 64 64 7 16 r2234S2560N64 r2234S2624N64
private theorem r2234S2304N256 : Budget r2234Packed 2234 r2234Den 2304 256 30 := @join r2234Packed 2234 r2234Den 2304 128 128 22 8 r2234S2304N128 r2234S2432N128
private theorem r2234S2560N148 : Budget r2234Packed 2234 r2234Den 2560 148 24 := @join r2234Packed 2234 r2234Den 2560 128 20 23 1 r2234S2560N128 r2234S2688N20
private theorem r2234S2304N404 : Budget r2234Packed 2234 r2234Den 2304 404 54 := @join r2234Packed 2234 r2234Den 2304 256 148 30 24 r2234S2304N256 r2234S2560N148
theorem r2234Part3 : Budget r2234Packed 2234 r2234Den 2304 404 54 := r2234S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
