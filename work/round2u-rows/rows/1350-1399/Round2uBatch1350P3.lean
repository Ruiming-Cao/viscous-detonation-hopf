import Round2uBatch1350Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1350G144 : Budget r1350Packed 1350 r1350Den 2304 16 1 := by decide +kernel
private theorem r1350G145 : Budget r1350Packed 1350 r1350Den 2320 16 1 := by decide +kernel
private theorem r1350G146 : Budget r1350Packed 1350 r1350Den 2336 16 1 := by decide +kernel
private theorem r1350G147 : Budget r1350Packed 1350 r1350Den 2352 16 1 := by decide +kernel
private theorem r1350G148 : Budget r1350Packed 1350 r1350Den 2368 16 1 := by decide +kernel
private theorem r1350G149 : Budget r1350Packed 1350 r1350Den 2384 16 1 := by decide +kernel
private theorem r1350G150 : Budget r1350Packed 1350 r1350Den 2400 16 1 := by decide +kernel
private theorem r1350G151 : Budget r1350Packed 1350 r1350Den 2416 16 1 := by decide +kernel
private theorem r1350G152 : Budget r1350Packed 1350 r1350Den 2432 16 1 := by decide +kernel
private theorem r1350G153 : Budget r1350Packed 1350 r1350Den 2448 16 1 := by decide +kernel
private theorem r1350G154 : Budget r1350Packed 1350 r1350Den 2464 16 1 := by decide +kernel
private theorem r1350G155 : Budget r1350Packed 1350 r1350Den 2480 16 1 := by decide +kernel
private theorem r1350G156 : Budget r1350Packed 1350 r1350Den 2496 16 1 := by decide +kernel
private theorem r1350G157 : Budget r1350Packed 1350 r1350Den 2512 16 1 := by decide +kernel
private theorem r1350G158 : Budget r1350Packed 1350 r1350Den 2528 16 1 := by decide +kernel
private theorem r1350G159 : Budget r1350Packed 1350 r1350Den 2544 16 1 := by decide +kernel
private theorem r1350G160 : Budget r1350Packed 1350 r1350Den 2560 16 1 := by decide +kernel
private theorem r1350G161 : Budget r1350Packed 1350 r1350Den 2576 16 1 := by decide +kernel
private theorem r1350G162 : Budget r1350Packed 1350 r1350Den 2592 16 1 := by decide +kernel
private theorem r1350G163 : Budget r1350Packed 1350 r1350Den 2608 16 1 := by decide +kernel
private theorem r1350G164 : Budget r1350Packed 1350 r1350Den 2624 16 1 := by decide +kernel
private theorem r1350G165 : Budget r1350Packed 1350 r1350Den 2640 16 1 := by decide +kernel
private theorem r1350G166 : Budget r1350Packed 1350 r1350Den 2656 16 1 := by decide +kernel
private theorem r1350G167 : Budget r1350Packed 1350 r1350Den 2672 16 1 := by decide +kernel
private theorem r1350G168 : Budget r1350Packed 1350 r1350Den 2688 16 1 := by decide +kernel
private theorem r1350G169 : Budget r1350Packed 1350 r1350Den 2704 4 0 := by decide +kernel
private theorem r1350S2304N32 : Budget r1350Packed 1350 r1350Den 2304 32 2 := @join r1350Packed 1350 r1350Den 2304 16 16 1 1 r1350G144 r1350G145
private theorem r1350S2336N32 : Budget r1350Packed 1350 r1350Den 2336 32 2 := @join r1350Packed 1350 r1350Den 2336 16 16 1 1 r1350G146 r1350G147
private theorem r1350S2368N32 : Budget r1350Packed 1350 r1350Den 2368 32 2 := @join r1350Packed 1350 r1350Den 2368 16 16 1 1 r1350G148 r1350G149
private theorem r1350S2400N32 : Budget r1350Packed 1350 r1350Den 2400 32 2 := @join r1350Packed 1350 r1350Den 2400 16 16 1 1 r1350G150 r1350G151
private theorem r1350S2432N32 : Budget r1350Packed 1350 r1350Den 2432 32 2 := @join r1350Packed 1350 r1350Den 2432 16 16 1 1 r1350G152 r1350G153
private theorem r1350S2464N32 : Budget r1350Packed 1350 r1350Den 2464 32 2 := @join r1350Packed 1350 r1350Den 2464 16 16 1 1 r1350G154 r1350G155
private theorem r1350S2496N32 : Budget r1350Packed 1350 r1350Den 2496 32 2 := @join r1350Packed 1350 r1350Den 2496 16 16 1 1 r1350G156 r1350G157
private theorem r1350S2528N32 : Budget r1350Packed 1350 r1350Den 2528 32 2 := @join r1350Packed 1350 r1350Den 2528 16 16 1 1 r1350G158 r1350G159
private theorem r1350S2560N32 : Budget r1350Packed 1350 r1350Den 2560 32 2 := @join r1350Packed 1350 r1350Den 2560 16 16 1 1 r1350G160 r1350G161
private theorem r1350S2592N32 : Budget r1350Packed 1350 r1350Den 2592 32 2 := @join r1350Packed 1350 r1350Den 2592 16 16 1 1 r1350G162 r1350G163
private theorem r1350S2624N32 : Budget r1350Packed 1350 r1350Den 2624 32 2 := @join r1350Packed 1350 r1350Den 2624 16 16 1 1 r1350G164 r1350G165
private theorem r1350S2656N32 : Budget r1350Packed 1350 r1350Den 2656 32 2 := @join r1350Packed 1350 r1350Den 2656 16 16 1 1 r1350G166 r1350G167
private theorem r1350S2688N20 : Budget r1350Packed 1350 r1350Den 2688 20 1 := @join r1350Packed 1350 r1350Den 2688 16 4 1 0 r1350G168 r1350G169
private theorem r1350S2304N64 : Budget r1350Packed 1350 r1350Den 2304 64 4 := @join r1350Packed 1350 r1350Den 2304 32 32 2 2 r1350S2304N32 r1350S2336N32
private theorem r1350S2368N64 : Budget r1350Packed 1350 r1350Den 2368 64 4 := @join r1350Packed 1350 r1350Den 2368 32 32 2 2 r1350S2368N32 r1350S2400N32
private theorem r1350S2432N64 : Budget r1350Packed 1350 r1350Den 2432 64 4 := @join r1350Packed 1350 r1350Den 2432 32 32 2 2 r1350S2432N32 r1350S2464N32
private theorem r1350S2496N64 : Budget r1350Packed 1350 r1350Den 2496 64 4 := @join r1350Packed 1350 r1350Den 2496 32 32 2 2 r1350S2496N32 r1350S2528N32
private theorem r1350S2560N64 : Budget r1350Packed 1350 r1350Den 2560 64 4 := @join r1350Packed 1350 r1350Den 2560 32 32 2 2 r1350S2560N32 r1350S2592N32
private theorem r1350S2624N64 : Budget r1350Packed 1350 r1350Den 2624 64 4 := @join r1350Packed 1350 r1350Den 2624 32 32 2 2 r1350S2624N32 r1350S2656N32
private theorem r1350S2304N128 : Budget r1350Packed 1350 r1350Den 2304 128 8 := @join r1350Packed 1350 r1350Den 2304 64 64 4 4 r1350S2304N64 r1350S2368N64
private theorem r1350S2432N128 : Budget r1350Packed 1350 r1350Den 2432 128 8 := @join r1350Packed 1350 r1350Den 2432 64 64 4 4 r1350S2432N64 r1350S2496N64
private theorem r1350S2560N128 : Budget r1350Packed 1350 r1350Den 2560 128 8 := @join r1350Packed 1350 r1350Den 2560 64 64 4 4 r1350S2560N64 r1350S2624N64
private theorem r1350S2304N256 : Budget r1350Packed 1350 r1350Den 2304 256 16 := @join r1350Packed 1350 r1350Den 2304 128 128 8 8 r1350S2304N128 r1350S2432N128
private theorem r1350S2560N148 : Budget r1350Packed 1350 r1350Den 2560 148 9 := @join r1350Packed 1350 r1350Den 2560 128 20 8 1 r1350S2560N128 r1350S2688N20
private theorem r1350S2304N404 : Budget r1350Packed 1350 r1350Den 2304 404 25 := @join r1350Packed 1350 r1350Den 2304 256 148 16 9 r1350S2304N256 r1350S2560N148
theorem r1350Part3 : Budget r1350Packed 1350 r1350Den 2304 404 25 := r1350S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
