import Round2uBatch2557Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2557G144 : Budget r2557Packed 2557 r2557Den 2304 16 1 := by decide +kernel
private theorem r2557G145 : Budget r2557Packed 2557 r2557Den 2320 16 1 := by decide +kernel
private theorem r2557G146 : Budget r2557Packed 2557 r2557Den 2336 16 1 := by decide +kernel
private theorem r2557G147 : Budget r2557Packed 2557 r2557Den 2352 16 1 := by decide +kernel
private theorem r2557G148 : Budget r2557Packed 2557 r2557Den 2368 16 3 := by decide +kernel
private theorem r2557G149 : Budget r2557Packed 2557 r2557Den 2384 16 155 := by decide +kernel
private theorem r2557G150 : Budget r2557Packed 2557 r2557Den 2400 16 92 := by decide +kernel
private theorem r2557G151 : Budget r2557Packed 2557 r2557Den 2416 16 61 := by decide +kernel
private theorem r2557G152 : Budget r2557Packed 2557 r2557Den 2432 16 55 := by decide +kernel
private theorem r2557G153 : Budget r2557Packed 2557 r2557Den 2448 16 74 := by decide +kernel
private theorem r2557G154 : Budget r2557Packed 2557 r2557Den 2464 16 45 := by decide +kernel
private theorem r2557G155 : Budget r2557Packed 2557 r2557Den 2480 16 34 := by decide +kernel
private theorem r2557G156 : Budget r2557Packed 2557 r2557Den 2496 16 41 := by decide +kernel
private theorem r2557G157 : Budget r2557Packed 2557 r2557Den 2512 16 61 := by decide +kernel
private theorem r2557G158 : Budget r2557Packed 2557 r2557Den 2528 16 85 := by decide +kernel
private theorem r2557G159 : Budget r2557Packed 2557 r2557Den 2544 16 127 := by decide +kernel
private theorem r2557G160 : Budget r2557Packed 2557 r2557Den 2560 16 107 := by decide +kernel
private theorem r2557G161 : Budget r2557Packed 2557 r2557Den 2576 16 135 := by decide +kernel
private theorem r2557G162 : Budget r2557Packed 2557 r2557Den 2592 16 228 := by decide +kernel
private theorem r2557G163 : Budget r2557Packed 2557 r2557Den 2608 16 192 := by decide +kernel
private theorem r2557G164 : Budget r2557Packed 2557 r2557Den 2624 16 140 := by decide +kernel
private theorem r2557G165 : Budget r2557Packed 2557 r2557Den 2640 16 347 := by decide +kernel
private theorem r2557G166 : Budget r2557Packed 2557 r2557Den 2656 16 492 := by decide +kernel
private theorem r2557G167 : Budget r2557Packed 2557 r2557Den 2672 16 177 := by decide +kernel
private theorem r2557G168 : Budget r2557Packed 2557 r2557Den 2688 16 9 := by decide +kernel
private theorem r2557G169 : Budget r2557Packed 2557 r2557Den 2704 4 0 := by decide +kernel
private theorem r2557S2304N32 : Budget r2557Packed 2557 r2557Den 2304 32 2 := @join r2557Packed 2557 r2557Den 2304 16 16 1 1 r2557G144 r2557G145
private theorem r2557S2336N32 : Budget r2557Packed 2557 r2557Den 2336 32 2 := @join r2557Packed 2557 r2557Den 2336 16 16 1 1 r2557G146 r2557G147
private theorem r2557S2368N32 : Budget r2557Packed 2557 r2557Den 2368 32 158 := @join r2557Packed 2557 r2557Den 2368 16 16 3 155 r2557G148 r2557G149
private theorem r2557S2400N32 : Budget r2557Packed 2557 r2557Den 2400 32 153 := @join r2557Packed 2557 r2557Den 2400 16 16 92 61 r2557G150 r2557G151
private theorem r2557S2432N32 : Budget r2557Packed 2557 r2557Den 2432 32 129 := @join r2557Packed 2557 r2557Den 2432 16 16 55 74 r2557G152 r2557G153
private theorem r2557S2464N32 : Budget r2557Packed 2557 r2557Den 2464 32 79 := @join r2557Packed 2557 r2557Den 2464 16 16 45 34 r2557G154 r2557G155
private theorem r2557S2496N32 : Budget r2557Packed 2557 r2557Den 2496 32 102 := @join r2557Packed 2557 r2557Den 2496 16 16 41 61 r2557G156 r2557G157
private theorem r2557S2528N32 : Budget r2557Packed 2557 r2557Den 2528 32 212 := @join r2557Packed 2557 r2557Den 2528 16 16 85 127 r2557G158 r2557G159
private theorem r2557S2560N32 : Budget r2557Packed 2557 r2557Den 2560 32 242 := @join r2557Packed 2557 r2557Den 2560 16 16 107 135 r2557G160 r2557G161
private theorem r2557S2592N32 : Budget r2557Packed 2557 r2557Den 2592 32 420 := @join r2557Packed 2557 r2557Den 2592 16 16 228 192 r2557G162 r2557G163
private theorem r2557S2624N32 : Budget r2557Packed 2557 r2557Den 2624 32 487 := @join r2557Packed 2557 r2557Den 2624 16 16 140 347 r2557G164 r2557G165
private theorem r2557S2656N32 : Budget r2557Packed 2557 r2557Den 2656 32 669 := @join r2557Packed 2557 r2557Den 2656 16 16 492 177 r2557G166 r2557G167
private theorem r2557S2688N20 : Budget r2557Packed 2557 r2557Den 2688 20 9 := @join r2557Packed 2557 r2557Den 2688 16 4 9 0 r2557G168 r2557G169
private theorem r2557S2304N64 : Budget r2557Packed 2557 r2557Den 2304 64 4 := @join r2557Packed 2557 r2557Den 2304 32 32 2 2 r2557S2304N32 r2557S2336N32
private theorem r2557S2368N64 : Budget r2557Packed 2557 r2557Den 2368 64 311 := @join r2557Packed 2557 r2557Den 2368 32 32 158 153 r2557S2368N32 r2557S2400N32
private theorem r2557S2432N64 : Budget r2557Packed 2557 r2557Den 2432 64 208 := @join r2557Packed 2557 r2557Den 2432 32 32 129 79 r2557S2432N32 r2557S2464N32
private theorem r2557S2496N64 : Budget r2557Packed 2557 r2557Den 2496 64 314 := @join r2557Packed 2557 r2557Den 2496 32 32 102 212 r2557S2496N32 r2557S2528N32
private theorem r2557S2560N64 : Budget r2557Packed 2557 r2557Den 2560 64 662 := @join r2557Packed 2557 r2557Den 2560 32 32 242 420 r2557S2560N32 r2557S2592N32
private theorem r2557S2624N64 : Budget r2557Packed 2557 r2557Den 2624 64 1156 := @join r2557Packed 2557 r2557Den 2624 32 32 487 669 r2557S2624N32 r2557S2656N32
private theorem r2557S2304N128 : Budget r2557Packed 2557 r2557Den 2304 128 315 := @join r2557Packed 2557 r2557Den 2304 64 64 4 311 r2557S2304N64 r2557S2368N64
private theorem r2557S2432N128 : Budget r2557Packed 2557 r2557Den 2432 128 522 := @join r2557Packed 2557 r2557Den 2432 64 64 208 314 r2557S2432N64 r2557S2496N64
private theorem r2557S2560N128 : Budget r2557Packed 2557 r2557Den 2560 128 1818 := @join r2557Packed 2557 r2557Den 2560 64 64 662 1156 r2557S2560N64 r2557S2624N64
private theorem r2557S2304N256 : Budget r2557Packed 2557 r2557Den 2304 256 837 := @join r2557Packed 2557 r2557Den 2304 128 128 315 522 r2557S2304N128 r2557S2432N128
private theorem r2557S2560N148 : Budget r2557Packed 2557 r2557Den 2560 148 1827 := @join r2557Packed 2557 r2557Den 2560 128 20 1818 9 r2557S2560N128 r2557S2688N20
private theorem r2557S2304N404 : Budget r2557Packed 2557 r2557Den 2304 404 2664 := @join r2557Packed 2557 r2557Den 2304 256 148 837 1827 r2557S2304N256 r2557S2560N148
theorem r2557Part3 : Budget r2557Packed 2557 r2557Den 2304 404 2664 := r2557S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
