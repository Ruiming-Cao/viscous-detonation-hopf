import Round2uBatch2327Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2327G144 : Budget r2327Packed 2327 r2327Den 2304 16 18 := by decide +kernel
private theorem r2327G145 : Budget r2327Packed 2327 r2327Den 2320 16 42 := by decide +kernel
private theorem r2327G146 : Budget r2327Packed 2327 r2327Den 2336 16 12 := by decide +kernel
private theorem r2327G147 : Budget r2327Packed 2327 r2327Den 2352 16 8 := by decide +kernel
private theorem r2327G148 : Budget r2327Packed 2327 r2327Den 2368 16 8 := by decide +kernel
private theorem r2327G149 : Budget r2327Packed 2327 r2327Den 2384 16 3 := by decide +kernel
private theorem r2327G150 : Budget r2327Packed 2327 r2327Den 2400 16 4 := by decide +kernel
private theorem r2327G151 : Budget r2327Packed 2327 r2327Den 2416 16 3 := by decide +kernel
private theorem r2327G152 : Budget r2327Packed 2327 r2327Den 2432 16 3 := by decide +kernel
private theorem r2327G153 : Budget r2327Packed 2327 r2327Den 2448 16 2 := by decide +kernel
private theorem r2327G154 : Budget r2327Packed 2327 r2327Den 2464 16 2 := by decide +kernel
private theorem r2327G155 : Budget r2327Packed 2327 r2327Den 2480 16 2 := by decide +kernel
private theorem r2327G156 : Budget r2327Packed 2327 r2327Den 2496 16 2 := by decide +kernel
private theorem r2327G157 : Budget r2327Packed 2327 r2327Den 2512 16 2 := by decide +kernel
private theorem r2327G158 : Budget r2327Packed 2327 r2327Den 2528 16 4 := by decide +kernel
private theorem r2327G159 : Budget r2327Packed 2327 r2327Den 2544 16 3 := by decide +kernel
private theorem r2327G160 : Budget r2327Packed 2327 r2327Den 2560 16 5 := by decide +kernel
private theorem r2327G161 : Budget r2327Packed 2327 r2327Den 2576 16 3 := by decide +kernel
private theorem r2327G162 : Budget r2327Packed 2327 r2327Den 2592 16 6 := by decide +kernel
private theorem r2327G163 : Budget r2327Packed 2327 r2327Den 2608 16 8 := by decide +kernel
private theorem r2327G164 : Budget r2327Packed 2327 r2327Den 2624 16 11 := by decide +kernel
private theorem r2327G165 : Budget r2327Packed 2327 r2327Den 2640 16 16 := by decide +kernel
private theorem r2327G166 : Budget r2327Packed 2327 r2327Den 2656 16 15 := by decide +kernel
private theorem r2327G167 : Budget r2327Packed 2327 r2327Den 2672 16 8 := by decide +kernel
private theorem r2327G168 : Budget r2327Packed 2327 r2327Den 2688 16 1 := by decide +kernel
private theorem r2327G169 : Budget r2327Packed 2327 r2327Den 2704 4 0 := by decide +kernel
private theorem r2327S2304N32 : Budget r2327Packed 2327 r2327Den 2304 32 60 := @join r2327Packed 2327 r2327Den 2304 16 16 18 42 r2327G144 r2327G145
private theorem r2327S2336N32 : Budget r2327Packed 2327 r2327Den 2336 32 20 := @join r2327Packed 2327 r2327Den 2336 16 16 12 8 r2327G146 r2327G147
private theorem r2327S2368N32 : Budget r2327Packed 2327 r2327Den 2368 32 11 := @join r2327Packed 2327 r2327Den 2368 16 16 8 3 r2327G148 r2327G149
private theorem r2327S2400N32 : Budget r2327Packed 2327 r2327Den 2400 32 7 := @join r2327Packed 2327 r2327Den 2400 16 16 4 3 r2327G150 r2327G151
private theorem r2327S2432N32 : Budget r2327Packed 2327 r2327Den 2432 32 5 := @join r2327Packed 2327 r2327Den 2432 16 16 3 2 r2327G152 r2327G153
private theorem r2327S2464N32 : Budget r2327Packed 2327 r2327Den 2464 32 4 := @join r2327Packed 2327 r2327Den 2464 16 16 2 2 r2327G154 r2327G155
private theorem r2327S2496N32 : Budget r2327Packed 2327 r2327Den 2496 32 4 := @join r2327Packed 2327 r2327Den 2496 16 16 2 2 r2327G156 r2327G157
private theorem r2327S2528N32 : Budget r2327Packed 2327 r2327Den 2528 32 7 := @join r2327Packed 2327 r2327Den 2528 16 16 4 3 r2327G158 r2327G159
private theorem r2327S2560N32 : Budget r2327Packed 2327 r2327Den 2560 32 8 := @join r2327Packed 2327 r2327Den 2560 16 16 5 3 r2327G160 r2327G161
private theorem r2327S2592N32 : Budget r2327Packed 2327 r2327Den 2592 32 14 := @join r2327Packed 2327 r2327Den 2592 16 16 6 8 r2327G162 r2327G163
private theorem r2327S2624N32 : Budget r2327Packed 2327 r2327Den 2624 32 27 := @join r2327Packed 2327 r2327Den 2624 16 16 11 16 r2327G164 r2327G165
private theorem r2327S2656N32 : Budget r2327Packed 2327 r2327Den 2656 32 23 := @join r2327Packed 2327 r2327Den 2656 16 16 15 8 r2327G166 r2327G167
private theorem r2327S2688N20 : Budget r2327Packed 2327 r2327Den 2688 20 1 := @join r2327Packed 2327 r2327Den 2688 16 4 1 0 r2327G168 r2327G169
private theorem r2327S2304N64 : Budget r2327Packed 2327 r2327Den 2304 64 80 := @join r2327Packed 2327 r2327Den 2304 32 32 60 20 r2327S2304N32 r2327S2336N32
private theorem r2327S2368N64 : Budget r2327Packed 2327 r2327Den 2368 64 18 := @join r2327Packed 2327 r2327Den 2368 32 32 11 7 r2327S2368N32 r2327S2400N32
private theorem r2327S2432N64 : Budget r2327Packed 2327 r2327Den 2432 64 9 := @join r2327Packed 2327 r2327Den 2432 32 32 5 4 r2327S2432N32 r2327S2464N32
private theorem r2327S2496N64 : Budget r2327Packed 2327 r2327Den 2496 64 11 := @join r2327Packed 2327 r2327Den 2496 32 32 4 7 r2327S2496N32 r2327S2528N32
private theorem r2327S2560N64 : Budget r2327Packed 2327 r2327Den 2560 64 22 := @join r2327Packed 2327 r2327Den 2560 32 32 8 14 r2327S2560N32 r2327S2592N32
private theorem r2327S2624N64 : Budget r2327Packed 2327 r2327Den 2624 64 50 := @join r2327Packed 2327 r2327Den 2624 32 32 27 23 r2327S2624N32 r2327S2656N32
private theorem r2327S2304N128 : Budget r2327Packed 2327 r2327Den 2304 128 98 := @join r2327Packed 2327 r2327Den 2304 64 64 80 18 r2327S2304N64 r2327S2368N64
private theorem r2327S2432N128 : Budget r2327Packed 2327 r2327Den 2432 128 20 := @join r2327Packed 2327 r2327Den 2432 64 64 9 11 r2327S2432N64 r2327S2496N64
private theorem r2327S2560N128 : Budget r2327Packed 2327 r2327Den 2560 128 72 := @join r2327Packed 2327 r2327Den 2560 64 64 22 50 r2327S2560N64 r2327S2624N64
private theorem r2327S2304N256 : Budget r2327Packed 2327 r2327Den 2304 256 118 := @join r2327Packed 2327 r2327Den 2304 128 128 98 20 r2327S2304N128 r2327S2432N128
private theorem r2327S2560N148 : Budget r2327Packed 2327 r2327Den 2560 148 73 := @join r2327Packed 2327 r2327Den 2560 128 20 72 1 r2327S2560N128 r2327S2688N20
private theorem r2327S2304N404 : Budget r2327Packed 2327 r2327Den 2304 404 191 := @join r2327Packed 2327 r2327Den 2304 256 148 118 73 r2327S2304N256 r2327S2560N148
theorem r2327Part3 : Budget r2327Packed 2327 r2327Den 2304 404 191 := r2327S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
