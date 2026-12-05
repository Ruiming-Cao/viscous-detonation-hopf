import Round2uBatch2618Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2618G144 : Budget r2618Packed 2618 r2618Den 2304 16 1 := by decide +kernel
private theorem r2618G145 : Budget r2618Packed 2618 r2618Den 2320 16 1 := by decide +kernel
private theorem r2618G146 : Budget r2618Packed 2618 r2618Den 2336 16 1 := by decide +kernel
private theorem r2618G147 : Budget r2618Packed 2618 r2618Den 2352 16 1 := by decide +kernel
private theorem r2618G148 : Budget r2618Packed 2618 r2618Den 2368 16 4 := by decide +kernel
private theorem r2618G149 : Budget r2618Packed 2618 r2618Den 2384 16 161 := by decide +kernel
private theorem r2618G150 : Budget r2618Packed 2618 r2618Den 2400 16 73 := by decide +kernel
private theorem r2618G151 : Budget r2618Packed 2618 r2618Den 2416 16 60 := by decide +kernel
private theorem r2618G152 : Budget r2618Packed 2618 r2618Den 2432 16 53 := by decide +kernel
private theorem r2618G153 : Budget r2618Packed 2618 r2618Den 2448 16 70 := by decide +kernel
private theorem r2618G154 : Budget r2618Packed 2618 r2618Den 2464 16 51 := by decide +kernel
private theorem r2618G155 : Budget r2618Packed 2618 r2618Den 2480 16 67 := by decide +kernel
private theorem r2618G156 : Budget r2618Packed 2618 r2618Den 2496 16 97 := by decide +kernel
private theorem r2618G157 : Budget r2618Packed 2618 r2618Den 2512 16 75 := by decide +kernel
private theorem r2618G158 : Budget r2618Packed 2618 r2618Den 2528 16 78 := by decide +kernel
private theorem r2618G159 : Budget r2618Packed 2618 r2618Den 2544 16 130 := by decide +kernel
private theorem r2618G160 : Budget r2618Packed 2618 r2618Den 2560 16 128 := by decide +kernel
private theorem r2618G161 : Budget r2618Packed 2618 r2618Den 2576 16 178 := by decide +kernel
private theorem r2618G162 : Budget r2618Packed 2618 r2618Den 2592 16 322 := by decide +kernel
private theorem r2618G163 : Budget r2618Packed 2618 r2618Den 2608 16 150 := by decide +kernel
private theorem r2618G164 : Budget r2618Packed 2618 r2618Den 2624 16 273 := by decide +kernel
private theorem r2618G165 : Budget r2618Packed 2618 r2618Den 2640 16 393 := by decide +kernel
private theorem r2618G166 : Budget r2618Packed 2618 r2618Den 2656 16 734 := by decide +kernel
private theorem r2618G167 : Budget r2618Packed 2618 r2618Den 2672 16 405 := by decide +kernel
private theorem r2618G168 : Budget r2618Packed 2618 r2618Den 2688 16 15 := by decide +kernel
private theorem r2618G169 : Budget r2618Packed 2618 r2618Den 2704 4 0 := by decide +kernel
private theorem r2618S2304N32 : Budget r2618Packed 2618 r2618Den 2304 32 2 := @join r2618Packed 2618 r2618Den 2304 16 16 1 1 r2618G144 r2618G145
private theorem r2618S2336N32 : Budget r2618Packed 2618 r2618Den 2336 32 2 := @join r2618Packed 2618 r2618Den 2336 16 16 1 1 r2618G146 r2618G147
private theorem r2618S2368N32 : Budget r2618Packed 2618 r2618Den 2368 32 165 := @join r2618Packed 2618 r2618Den 2368 16 16 4 161 r2618G148 r2618G149
private theorem r2618S2400N32 : Budget r2618Packed 2618 r2618Den 2400 32 133 := @join r2618Packed 2618 r2618Den 2400 16 16 73 60 r2618G150 r2618G151
private theorem r2618S2432N32 : Budget r2618Packed 2618 r2618Den 2432 32 123 := @join r2618Packed 2618 r2618Den 2432 16 16 53 70 r2618G152 r2618G153
private theorem r2618S2464N32 : Budget r2618Packed 2618 r2618Den 2464 32 118 := @join r2618Packed 2618 r2618Den 2464 16 16 51 67 r2618G154 r2618G155
private theorem r2618S2496N32 : Budget r2618Packed 2618 r2618Den 2496 32 172 := @join r2618Packed 2618 r2618Den 2496 16 16 97 75 r2618G156 r2618G157
private theorem r2618S2528N32 : Budget r2618Packed 2618 r2618Den 2528 32 208 := @join r2618Packed 2618 r2618Den 2528 16 16 78 130 r2618G158 r2618G159
private theorem r2618S2560N32 : Budget r2618Packed 2618 r2618Den 2560 32 306 := @join r2618Packed 2618 r2618Den 2560 16 16 128 178 r2618G160 r2618G161
private theorem r2618S2592N32 : Budget r2618Packed 2618 r2618Den 2592 32 472 := @join r2618Packed 2618 r2618Den 2592 16 16 322 150 r2618G162 r2618G163
private theorem r2618S2624N32 : Budget r2618Packed 2618 r2618Den 2624 32 666 := @join r2618Packed 2618 r2618Den 2624 16 16 273 393 r2618G164 r2618G165
private theorem r2618S2656N32 : Budget r2618Packed 2618 r2618Den 2656 32 1139 := @join r2618Packed 2618 r2618Den 2656 16 16 734 405 r2618G166 r2618G167
private theorem r2618S2688N20 : Budget r2618Packed 2618 r2618Den 2688 20 15 := @join r2618Packed 2618 r2618Den 2688 16 4 15 0 r2618G168 r2618G169
private theorem r2618S2304N64 : Budget r2618Packed 2618 r2618Den 2304 64 4 := @join r2618Packed 2618 r2618Den 2304 32 32 2 2 r2618S2304N32 r2618S2336N32
private theorem r2618S2368N64 : Budget r2618Packed 2618 r2618Den 2368 64 298 := @join r2618Packed 2618 r2618Den 2368 32 32 165 133 r2618S2368N32 r2618S2400N32
private theorem r2618S2432N64 : Budget r2618Packed 2618 r2618Den 2432 64 241 := @join r2618Packed 2618 r2618Den 2432 32 32 123 118 r2618S2432N32 r2618S2464N32
private theorem r2618S2496N64 : Budget r2618Packed 2618 r2618Den 2496 64 380 := @join r2618Packed 2618 r2618Den 2496 32 32 172 208 r2618S2496N32 r2618S2528N32
private theorem r2618S2560N64 : Budget r2618Packed 2618 r2618Den 2560 64 778 := @join r2618Packed 2618 r2618Den 2560 32 32 306 472 r2618S2560N32 r2618S2592N32
private theorem r2618S2624N64 : Budget r2618Packed 2618 r2618Den 2624 64 1805 := @join r2618Packed 2618 r2618Den 2624 32 32 666 1139 r2618S2624N32 r2618S2656N32
private theorem r2618S2304N128 : Budget r2618Packed 2618 r2618Den 2304 128 302 := @join r2618Packed 2618 r2618Den 2304 64 64 4 298 r2618S2304N64 r2618S2368N64
private theorem r2618S2432N128 : Budget r2618Packed 2618 r2618Den 2432 128 621 := @join r2618Packed 2618 r2618Den 2432 64 64 241 380 r2618S2432N64 r2618S2496N64
private theorem r2618S2560N128 : Budget r2618Packed 2618 r2618Den 2560 128 2583 := @join r2618Packed 2618 r2618Den 2560 64 64 778 1805 r2618S2560N64 r2618S2624N64
private theorem r2618S2304N256 : Budget r2618Packed 2618 r2618Den 2304 256 923 := @join r2618Packed 2618 r2618Den 2304 128 128 302 621 r2618S2304N128 r2618S2432N128
private theorem r2618S2560N148 : Budget r2618Packed 2618 r2618Den 2560 148 2598 := @join r2618Packed 2618 r2618Den 2560 128 20 2583 15 r2618S2560N128 r2618S2688N20
private theorem r2618S2304N404 : Budget r2618Packed 2618 r2618Den 2304 404 3521 := @join r2618Packed 2618 r2618Den 2304 256 148 923 2598 r2618S2304N256 r2618S2560N148
theorem r2618Part3 : Budget r2618Packed 2618 r2618Den 2304 404 3521 := r2618S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
