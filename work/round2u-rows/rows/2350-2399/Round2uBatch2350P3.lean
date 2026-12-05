import Round2uBatch2350Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2350G144 : Budget r2350Packed 2350 r2350Den 2304 16 3 := by decide +kernel
private theorem r2350G145 : Budget r2350Packed 2350 r2350Den 2320 16 6 := by decide +kernel
private theorem r2350G146 : Budget r2350Packed 2350 r2350Den 2336 16 43 := by decide +kernel
private theorem r2350G147 : Budget r2350Packed 2350 r2350Den 2352 16 37 := by decide +kernel
private theorem r2350G148 : Budget r2350Packed 2350 r2350Den 2368 16 53 := by decide +kernel
private theorem r2350G149 : Budget r2350Packed 2350 r2350Den 2384 16 19 := by decide +kernel
private theorem r2350G150 : Budget r2350Packed 2350 r2350Den 2400 16 17 := by decide +kernel
private theorem r2350G151 : Budget r2350Packed 2350 r2350Den 2416 16 19 := by decide +kernel
private theorem r2350G152 : Budget r2350Packed 2350 r2350Den 2432 16 15 := by decide +kernel
private theorem r2350G153 : Budget r2350Packed 2350 r2350Den 2448 16 8 := by decide +kernel
private theorem r2350G154 : Budget r2350Packed 2350 r2350Den 2464 16 11 := by decide +kernel
private theorem r2350G155 : Budget r2350Packed 2350 r2350Den 2480 16 6 := by decide +kernel
private theorem r2350G156 : Budget r2350Packed 2350 r2350Den 2496 16 11 := by decide +kernel
private theorem r2350G157 : Budget r2350Packed 2350 r2350Den 2512 16 12 := by decide +kernel
private theorem r2350G158 : Budget r2350Packed 2350 r2350Den 2528 16 16 := by decide +kernel
private theorem r2350G159 : Budget r2350Packed 2350 r2350Den 2544 16 21 := by decide +kernel
private theorem r2350G160 : Budget r2350Packed 2350 r2350Den 2560 16 24 := by decide +kernel
private theorem r2350G161 : Budget r2350Packed 2350 r2350Den 2576 16 27 := by decide +kernel
private theorem r2350G162 : Budget r2350Packed 2350 r2350Den 2592 16 40 := by decide +kernel
private theorem r2350G163 : Budget r2350Packed 2350 r2350Den 2608 16 74 := by decide +kernel
private theorem r2350G164 : Budget r2350Packed 2350 r2350Den 2624 16 55 := by decide +kernel
private theorem r2350G165 : Budget r2350Packed 2350 r2350Den 2640 16 92 := by decide +kernel
private theorem r2350G166 : Budget r2350Packed 2350 r2350Den 2656 16 83 := by decide +kernel
private theorem r2350G167 : Budget r2350Packed 2350 r2350Den 2672 16 58 := by decide +kernel
private theorem r2350G168 : Budget r2350Packed 2350 r2350Den 2688 16 2 := by decide +kernel
private theorem r2350G169 : Budget r2350Packed 2350 r2350Den 2704 4 0 := by decide +kernel
private theorem r2350S2304N32 : Budget r2350Packed 2350 r2350Den 2304 32 9 := @join r2350Packed 2350 r2350Den 2304 16 16 3 6 r2350G144 r2350G145
private theorem r2350S2336N32 : Budget r2350Packed 2350 r2350Den 2336 32 80 := @join r2350Packed 2350 r2350Den 2336 16 16 43 37 r2350G146 r2350G147
private theorem r2350S2368N32 : Budget r2350Packed 2350 r2350Den 2368 32 72 := @join r2350Packed 2350 r2350Den 2368 16 16 53 19 r2350G148 r2350G149
private theorem r2350S2400N32 : Budget r2350Packed 2350 r2350Den 2400 32 36 := @join r2350Packed 2350 r2350Den 2400 16 16 17 19 r2350G150 r2350G151
private theorem r2350S2432N32 : Budget r2350Packed 2350 r2350Den 2432 32 23 := @join r2350Packed 2350 r2350Den 2432 16 16 15 8 r2350G152 r2350G153
private theorem r2350S2464N32 : Budget r2350Packed 2350 r2350Den 2464 32 17 := @join r2350Packed 2350 r2350Den 2464 16 16 11 6 r2350G154 r2350G155
private theorem r2350S2496N32 : Budget r2350Packed 2350 r2350Den 2496 32 23 := @join r2350Packed 2350 r2350Den 2496 16 16 11 12 r2350G156 r2350G157
private theorem r2350S2528N32 : Budget r2350Packed 2350 r2350Den 2528 32 37 := @join r2350Packed 2350 r2350Den 2528 16 16 16 21 r2350G158 r2350G159
private theorem r2350S2560N32 : Budget r2350Packed 2350 r2350Den 2560 32 51 := @join r2350Packed 2350 r2350Den 2560 16 16 24 27 r2350G160 r2350G161
private theorem r2350S2592N32 : Budget r2350Packed 2350 r2350Den 2592 32 114 := @join r2350Packed 2350 r2350Den 2592 16 16 40 74 r2350G162 r2350G163
private theorem r2350S2624N32 : Budget r2350Packed 2350 r2350Den 2624 32 147 := @join r2350Packed 2350 r2350Den 2624 16 16 55 92 r2350G164 r2350G165
private theorem r2350S2656N32 : Budget r2350Packed 2350 r2350Den 2656 32 141 := @join r2350Packed 2350 r2350Den 2656 16 16 83 58 r2350G166 r2350G167
private theorem r2350S2688N20 : Budget r2350Packed 2350 r2350Den 2688 20 2 := @join r2350Packed 2350 r2350Den 2688 16 4 2 0 r2350G168 r2350G169
private theorem r2350S2304N64 : Budget r2350Packed 2350 r2350Den 2304 64 89 := @join r2350Packed 2350 r2350Den 2304 32 32 9 80 r2350S2304N32 r2350S2336N32
private theorem r2350S2368N64 : Budget r2350Packed 2350 r2350Den 2368 64 108 := @join r2350Packed 2350 r2350Den 2368 32 32 72 36 r2350S2368N32 r2350S2400N32
private theorem r2350S2432N64 : Budget r2350Packed 2350 r2350Den 2432 64 40 := @join r2350Packed 2350 r2350Den 2432 32 32 23 17 r2350S2432N32 r2350S2464N32
private theorem r2350S2496N64 : Budget r2350Packed 2350 r2350Den 2496 64 60 := @join r2350Packed 2350 r2350Den 2496 32 32 23 37 r2350S2496N32 r2350S2528N32
private theorem r2350S2560N64 : Budget r2350Packed 2350 r2350Den 2560 64 165 := @join r2350Packed 2350 r2350Den 2560 32 32 51 114 r2350S2560N32 r2350S2592N32
private theorem r2350S2624N64 : Budget r2350Packed 2350 r2350Den 2624 64 288 := @join r2350Packed 2350 r2350Den 2624 32 32 147 141 r2350S2624N32 r2350S2656N32
private theorem r2350S2304N128 : Budget r2350Packed 2350 r2350Den 2304 128 197 := @join r2350Packed 2350 r2350Den 2304 64 64 89 108 r2350S2304N64 r2350S2368N64
private theorem r2350S2432N128 : Budget r2350Packed 2350 r2350Den 2432 128 100 := @join r2350Packed 2350 r2350Den 2432 64 64 40 60 r2350S2432N64 r2350S2496N64
private theorem r2350S2560N128 : Budget r2350Packed 2350 r2350Den 2560 128 453 := @join r2350Packed 2350 r2350Den 2560 64 64 165 288 r2350S2560N64 r2350S2624N64
private theorem r2350S2304N256 : Budget r2350Packed 2350 r2350Den 2304 256 297 := @join r2350Packed 2350 r2350Den 2304 128 128 197 100 r2350S2304N128 r2350S2432N128
private theorem r2350S2560N148 : Budget r2350Packed 2350 r2350Den 2560 148 455 := @join r2350Packed 2350 r2350Den 2560 128 20 453 2 r2350S2560N128 r2350S2688N20
private theorem r2350S2304N404 : Budget r2350Packed 2350 r2350Den 2304 404 752 := @join r2350Packed 2350 r2350Den 2304 256 148 297 455 r2350S2304N256 r2350S2560N148
theorem r2350Part3 : Budget r2350Packed 2350 r2350Den 2304 404 752 := r2350S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
