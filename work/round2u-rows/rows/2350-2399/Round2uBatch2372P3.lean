import Round2uBatch2372Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2372G144 : Budget r2372Packed 2372 r2372Den 2304 16 1 := by decide +kernel
private theorem r2372G145 : Budget r2372Packed 2372 r2372Den 2320 16 1 := by decide +kernel
private theorem r2372G146 : Budget r2372Packed 2372 r2372Den 2336 16 1 := by decide +kernel
private theorem r2372G147 : Budget r2372Packed 2372 r2372Den 2352 16 2 := by decide +kernel
private theorem r2372G148 : Budget r2372Packed 2372 r2372Den 2368 16 11 := by decide +kernel
private theorem r2372G149 : Budget r2372Packed 2372 r2372Den 2384 16 6 := by decide +kernel
private theorem r2372G150 : Budget r2372Packed 2372 r2372Den 2400 16 8 := by decide +kernel
private theorem r2372G151 : Budget r2372Packed 2372 r2372Den 2416 16 6 := by decide +kernel
private theorem r2372G152 : Budget r2372Packed 2372 r2372Den 2432 16 8 := by decide +kernel
private theorem r2372G153 : Budget r2372Packed 2372 r2372Den 2448 16 4 := by decide +kernel
private theorem r2372G154 : Budget r2372Packed 2372 r2372Den 2464 16 5 := by decide +kernel
private theorem r2372G155 : Budget r2372Packed 2372 r2372Den 2480 16 4 := by decide +kernel
private theorem r2372G156 : Budget r2372Packed 2372 r2372Den 2496 16 3 := by decide +kernel
private theorem r2372G157 : Budget r2372Packed 2372 r2372Den 2512 16 4 := by decide +kernel
private theorem r2372G158 : Budget r2372Packed 2372 r2372Den 2528 16 4 := by decide +kernel
private theorem r2372G159 : Budget r2372Packed 2372 r2372Den 2544 16 11 := by decide +kernel
private theorem r2372G160 : Budget r2372Packed 2372 r2372Den 2560 16 10 := by decide +kernel
private theorem r2372G161 : Budget r2372Packed 2372 r2372Den 2576 16 13 := by decide +kernel
private theorem r2372G162 : Budget r2372Packed 2372 r2372Den 2592 16 11 := by decide +kernel
private theorem r2372G163 : Budget r2372Packed 2372 r2372Den 2608 16 29 := by decide +kernel
private theorem r2372G164 : Budget r2372Packed 2372 r2372Den 2624 16 19 := by decide +kernel
private theorem r2372G165 : Budget r2372Packed 2372 r2372Den 2640 16 31 := by decide +kernel
private theorem r2372G166 : Budget r2372Packed 2372 r2372Den 2656 16 31 := by decide +kernel
private theorem r2372G167 : Budget r2372Packed 2372 r2372Den 2672 16 39 := by decide +kernel
private theorem r2372G168 : Budget r2372Packed 2372 r2372Den 2688 16 1 := by decide +kernel
private theorem r2372G169 : Budget r2372Packed 2372 r2372Den 2704 4 0 := by decide +kernel
private theorem r2372S2304N32 : Budget r2372Packed 2372 r2372Den 2304 32 2 := @join r2372Packed 2372 r2372Den 2304 16 16 1 1 r2372G144 r2372G145
private theorem r2372S2336N32 : Budget r2372Packed 2372 r2372Den 2336 32 3 := @join r2372Packed 2372 r2372Den 2336 16 16 1 2 r2372G146 r2372G147
private theorem r2372S2368N32 : Budget r2372Packed 2372 r2372Den 2368 32 17 := @join r2372Packed 2372 r2372Den 2368 16 16 11 6 r2372G148 r2372G149
private theorem r2372S2400N32 : Budget r2372Packed 2372 r2372Den 2400 32 14 := @join r2372Packed 2372 r2372Den 2400 16 16 8 6 r2372G150 r2372G151
private theorem r2372S2432N32 : Budget r2372Packed 2372 r2372Den 2432 32 12 := @join r2372Packed 2372 r2372Den 2432 16 16 8 4 r2372G152 r2372G153
private theorem r2372S2464N32 : Budget r2372Packed 2372 r2372Den 2464 32 9 := @join r2372Packed 2372 r2372Den 2464 16 16 5 4 r2372G154 r2372G155
private theorem r2372S2496N32 : Budget r2372Packed 2372 r2372Den 2496 32 7 := @join r2372Packed 2372 r2372Den 2496 16 16 3 4 r2372G156 r2372G157
private theorem r2372S2528N32 : Budget r2372Packed 2372 r2372Den 2528 32 15 := @join r2372Packed 2372 r2372Den 2528 16 16 4 11 r2372G158 r2372G159
private theorem r2372S2560N32 : Budget r2372Packed 2372 r2372Den 2560 32 23 := @join r2372Packed 2372 r2372Den 2560 16 16 10 13 r2372G160 r2372G161
private theorem r2372S2592N32 : Budget r2372Packed 2372 r2372Den 2592 32 40 := @join r2372Packed 2372 r2372Den 2592 16 16 11 29 r2372G162 r2372G163
private theorem r2372S2624N32 : Budget r2372Packed 2372 r2372Den 2624 32 50 := @join r2372Packed 2372 r2372Den 2624 16 16 19 31 r2372G164 r2372G165
private theorem r2372S2656N32 : Budget r2372Packed 2372 r2372Den 2656 32 70 := @join r2372Packed 2372 r2372Den 2656 16 16 31 39 r2372G166 r2372G167
private theorem r2372S2688N20 : Budget r2372Packed 2372 r2372Den 2688 20 1 := @join r2372Packed 2372 r2372Den 2688 16 4 1 0 r2372G168 r2372G169
private theorem r2372S2304N64 : Budget r2372Packed 2372 r2372Den 2304 64 5 := @join r2372Packed 2372 r2372Den 2304 32 32 2 3 r2372S2304N32 r2372S2336N32
private theorem r2372S2368N64 : Budget r2372Packed 2372 r2372Den 2368 64 31 := @join r2372Packed 2372 r2372Den 2368 32 32 17 14 r2372S2368N32 r2372S2400N32
private theorem r2372S2432N64 : Budget r2372Packed 2372 r2372Den 2432 64 21 := @join r2372Packed 2372 r2372Den 2432 32 32 12 9 r2372S2432N32 r2372S2464N32
private theorem r2372S2496N64 : Budget r2372Packed 2372 r2372Den 2496 64 22 := @join r2372Packed 2372 r2372Den 2496 32 32 7 15 r2372S2496N32 r2372S2528N32
private theorem r2372S2560N64 : Budget r2372Packed 2372 r2372Den 2560 64 63 := @join r2372Packed 2372 r2372Den 2560 32 32 23 40 r2372S2560N32 r2372S2592N32
private theorem r2372S2624N64 : Budget r2372Packed 2372 r2372Den 2624 64 120 := @join r2372Packed 2372 r2372Den 2624 32 32 50 70 r2372S2624N32 r2372S2656N32
private theorem r2372S2304N128 : Budget r2372Packed 2372 r2372Den 2304 128 36 := @join r2372Packed 2372 r2372Den 2304 64 64 5 31 r2372S2304N64 r2372S2368N64
private theorem r2372S2432N128 : Budget r2372Packed 2372 r2372Den 2432 128 43 := @join r2372Packed 2372 r2372Den 2432 64 64 21 22 r2372S2432N64 r2372S2496N64
private theorem r2372S2560N128 : Budget r2372Packed 2372 r2372Den 2560 128 183 := @join r2372Packed 2372 r2372Den 2560 64 64 63 120 r2372S2560N64 r2372S2624N64
private theorem r2372S2304N256 : Budget r2372Packed 2372 r2372Den 2304 256 79 := @join r2372Packed 2372 r2372Den 2304 128 128 36 43 r2372S2304N128 r2372S2432N128
private theorem r2372S2560N148 : Budget r2372Packed 2372 r2372Den 2560 148 184 := @join r2372Packed 2372 r2372Den 2560 128 20 183 1 r2372S2560N128 r2372S2688N20
private theorem r2372S2304N404 : Budget r2372Packed 2372 r2372Den 2304 404 263 := @join r2372Packed 2372 r2372Den 2304 256 148 79 184 r2372S2304N256 r2372S2560N148
theorem r2372Part3 : Budget r2372Packed 2372 r2372Den 2304 404 263 := r2372S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
