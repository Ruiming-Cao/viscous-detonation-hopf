import Round2uBatch2383Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2383G144 : Budget r2383Packed 2383 r2383Den 2304 16 1 := by decide +kernel
private theorem r2383G145 : Budget r2383Packed 2383 r2383Den 2320 16 1 := by decide +kernel
private theorem r2383G146 : Budget r2383Packed 2383 r2383Den 2336 16 3 := by decide +kernel
private theorem r2383G147 : Budget r2383Packed 2383 r2383Den 2352 16 8 := by decide +kernel
private theorem r2383G148 : Budget r2383Packed 2383 r2383Den 2368 16 53 := by decide +kernel
private theorem r2383G149 : Budget r2383Packed 2383 r2383Den 2384 16 15 := by decide +kernel
private theorem r2383G150 : Budget r2383Packed 2383 r2383Den 2400 16 7 := by decide +kernel
private theorem r2383G151 : Budget r2383Packed 2383 r2383Den 2416 16 13 := by decide +kernel
private theorem r2383G152 : Budget r2383Packed 2383 r2383Den 2432 16 9 := by decide +kernel
private theorem r2383G153 : Budget r2383Packed 2383 r2383Den 2448 16 7 := by decide +kernel
private theorem r2383G154 : Budget r2383Packed 2383 r2383Den 2464 16 6 := by decide +kernel
private theorem r2383G155 : Budget r2383Packed 2383 r2383Den 2480 16 5 := by decide +kernel
private theorem r2383G156 : Budget r2383Packed 2383 r2383Den 2496 16 9 := by decide +kernel
private theorem r2383G157 : Budget r2383Packed 2383 r2383Den 2512 16 9 := by decide +kernel
private theorem r2383G158 : Budget r2383Packed 2383 r2383Den 2528 16 10 := by decide +kernel
private theorem r2383G159 : Budget r2383Packed 2383 r2383Den 2544 16 16 := by decide +kernel
private theorem r2383G160 : Budget r2383Packed 2383 r2383Den 2560 16 12 := by decide +kernel
private theorem r2383G161 : Budget r2383Packed 2383 r2383Den 2576 16 24 := by decide +kernel
private theorem r2383G162 : Budget r2383Packed 2383 r2383Den 2592 16 27 := by decide +kernel
private theorem r2383G163 : Budget r2383Packed 2383 r2383Den 2608 16 34 := by decide +kernel
private theorem r2383G164 : Budget r2383Packed 2383 r2383Den 2624 16 41 := by decide +kernel
private theorem r2383G165 : Budget r2383Packed 2383 r2383Den 2640 16 49 := by decide +kernel
private theorem r2383G166 : Budget r2383Packed 2383 r2383Den 2656 16 34 := by decide +kernel
private theorem r2383G167 : Budget r2383Packed 2383 r2383Den 2672 16 71 := by decide +kernel
private theorem r2383G168 : Budget r2383Packed 2383 r2383Den 2688 16 2 := by decide +kernel
private theorem r2383G169 : Budget r2383Packed 2383 r2383Den 2704 4 0 := by decide +kernel
private theorem r2383S2304N32 : Budget r2383Packed 2383 r2383Den 2304 32 2 := @join r2383Packed 2383 r2383Den 2304 16 16 1 1 r2383G144 r2383G145
private theorem r2383S2336N32 : Budget r2383Packed 2383 r2383Den 2336 32 11 := @join r2383Packed 2383 r2383Den 2336 16 16 3 8 r2383G146 r2383G147
private theorem r2383S2368N32 : Budget r2383Packed 2383 r2383Den 2368 32 68 := @join r2383Packed 2383 r2383Den 2368 16 16 53 15 r2383G148 r2383G149
private theorem r2383S2400N32 : Budget r2383Packed 2383 r2383Den 2400 32 20 := @join r2383Packed 2383 r2383Den 2400 16 16 7 13 r2383G150 r2383G151
private theorem r2383S2432N32 : Budget r2383Packed 2383 r2383Den 2432 32 16 := @join r2383Packed 2383 r2383Den 2432 16 16 9 7 r2383G152 r2383G153
private theorem r2383S2464N32 : Budget r2383Packed 2383 r2383Den 2464 32 11 := @join r2383Packed 2383 r2383Den 2464 16 16 6 5 r2383G154 r2383G155
private theorem r2383S2496N32 : Budget r2383Packed 2383 r2383Den 2496 32 18 := @join r2383Packed 2383 r2383Den 2496 16 16 9 9 r2383G156 r2383G157
private theorem r2383S2528N32 : Budget r2383Packed 2383 r2383Den 2528 32 26 := @join r2383Packed 2383 r2383Den 2528 16 16 10 16 r2383G158 r2383G159
private theorem r2383S2560N32 : Budget r2383Packed 2383 r2383Den 2560 32 36 := @join r2383Packed 2383 r2383Den 2560 16 16 12 24 r2383G160 r2383G161
private theorem r2383S2592N32 : Budget r2383Packed 2383 r2383Den 2592 32 61 := @join r2383Packed 2383 r2383Den 2592 16 16 27 34 r2383G162 r2383G163
private theorem r2383S2624N32 : Budget r2383Packed 2383 r2383Den 2624 32 90 := @join r2383Packed 2383 r2383Den 2624 16 16 41 49 r2383G164 r2383G165
private theorem r2383S2656N32 : Budget r2383Packed 2383 r2383Den 2656 32 105 := @join r2383Packed 2383 r2383Den 2656 16 16 34 71 r2383G166 r2383G167
private theorem r2383S2688N20 : Budget r2383Packed 2383 r2383Den 2688 20 2 := @join r2383Packed 2383 r2383Den 2688 16 4 2 0 r2383G168 r2383G169
private theorem r2383S2304N64 : Budget r2383Packed 2383 r2383Den 2304 64 13 := @join r2383Packed 2383 r2383Den 2304 32 32 2 11 r2383S2304N32 r2383S2336N32
private theorem r2383S2368N64 : Budget r2383Packed 2383 r2383Den 2368 64 88 := @join r2383Packed 2383 r2383Den 2368 32 32 68 20 r2383S2368N32 r2383S2400N32
private theorem r2383S2432N64 : Budget r2383Packed 2383 r2383Den 2432 64 27 := @join r2383Packed 2383 r2383Den 2432 32 32 16 11 r2383S2432N32 r2383S2464N32
private theorem r2383S2496N64 : Budget r2383Packed 2383 r2383Den 2496 64 44 := @join r2383Packed 2383 r2383Den 2496 32 32 18 26 r2383S2496N32 r2383S2528N32
private theorem r2383S2560N64 : Budget r2383Packed 2383 r2383Den 2560 64 97 := @join r2383Packed 2383 r2383Den 2560 32 32 36 61 r2383S2560N32 r2383S2592N32
private theorem r2383S2624N64 : Budget r2383Packed 2383 r2383Den 2624 64 195 := @join r2383Packed 2383 r2383Den 2624 32 32 90 105 r2383S2624N32 r2383S2656N32
private theorem r2383S2304N128 : Budget r2383Packed 2383 r2383Den 2304 128 101 := @join r2383Packed 2383 r2383Den 2304 64 64 13 88 r2383S2304N64 r2383S2368N64
private theorem r2383S2432N128 : Budget r2383Packed 2383 r2383Den 2432 128 71 := @join r2383Packed 2383 r2383Den 2432 64 64 27 44 r2383S2432N64 r2383S2496N64
private theorem r2383S2560N128 : Budget r2383Packed 2383 r2383Den 2560 128 292 := @join r2383Packed 2383 r2383Den 2560 64 64 97 195 r2383S2560N64 r2383S2624N64
private theorem r2383S2304N256 : Budget r2383Packed 2383 r2383Den 2304 256 172 := @join r2383Packed 2383 r2383Den 2304 128 128 101 71 r2383S2304N128 r2383S2432N128
private theorem r2383S2560N148 : Budget r2383Packed 2383 r2383Den 2560 148 294 := @join r2383Packed 2383 r2383Den 2560 128 20 292 2 r2383S2560N128 r2383S2688N20
private theorem r2383S2304N404 : Budget r2383Packed 2383 r2383Den 2304 404 466 := @join r2383Packed 2383 r2383Den 2304 256 148 172 294 r2383S2304N256 r2383S2560N148
theorem r2383Part3 : Budget r2383Packed 2383 r2383Den 2304 404 466 := r2383S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
