import Round2uBatch1618Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1618G144 : Budget r1618Packed 1618 r1618Den 2304 16 1 := by decide +kernel
private theorem r1618G145 : Budget r1618Packed 1618 r1618Den 2320 16 1 := by decide +kernel
private theorem r1618G146 : Budget r1618Packed 1618 r1618Den 2336 16 1 := by decide +kernel
private theorem r1618G147 : Budget r1618Packed 1618 r1618Den 2352 16 1 := by decide +kernel
private theorem r1618G148 : Budget r1618Packed 1618 r1618Den 2368 16 1 := by decide +kernel
private theorem r1618G149 : Budget r1618Packed 1618 r1618Den 2384 16 1 := by decide +kernel
private theorem r1618G150 : Budget r1618Packed 1618 r1618Den 2400 16 1 := by decide +kernel
private theorem r1618G151 : Budget r1618Packed 1618 r1618Den 2416 16 1 := by decide +kernel
private theorem r1618G152 : Budget r1618Packed 1618 r1618Den 2432 16 1 := by decide +kernel
private theorem r1618G153 : Budget r1618Packed 1618 r1618Den 2448 16 1 := by decide +kernel
private theorem r1618G154 : Budget r1618Packed 1618 r1618Den 2464 16 1 := by decide +kernel
private theorem r1618G155 : Budget r1618Packed 1618 r1618Den 2480 16 1 := by decide +kernel
private theorem r1618G156 : Budget r1618Packed 1618 r1618Den 2496 16 1 := by decide +kernel
private theorem r1618G157 : Budget r1618Packed 1618 r1618Den 2512 16 1 := by decide +kernel
private theorem r1618G158 : Budget r1618Packed 1618 r1618Den 2528 16 1 := by decide +kernel
private theorem r1618G159 : Budget r1618Packed 1618 r1618Den 2544 16 1 := by decide +kernel
private theorem r1618G160 : Budget r1618Packed 1618 r1618Den 2560 16 1 := by decide +kernel
private theorem r1618G161 : Budget r1618Packed 1618 r1618Den 2576 16 1 := by decide +kernel
private theorem r1618G162 : Budget r1618Packed 1618 r1618Den 2592 16 1 := by decide +kernel
private theorem r1618G163 : Budget r1618Packed 1618 r1618Den 2608 16 1 := by decide +kernel
private theorem r1618G164 : Budget r1618Packed 1618 r1618Den 2624 16 1 := by decide +kernel
private theorem r1618G165 : Budget r1618Packed 1618 r1618Den 2640 16 1 := by decide +kernel
private theorem r1618G166 : Budget r1618Packed 1618 r1618Den 2656 16 1 := by decide +kernel
private theorem r1618G167 : Budget r1618Packed 1618 r1618Den 2672 16 1 := by decide +kernel
private theorem r1618G168 : Budget r1618Packed 1618 r1618Den 2688 16 1 := by decide +kernel
private theorem r1618G169 : Budget r1618Packed 1618 r1618Den 2704 4 0 := by decide +kernel
private theorem r1618S2304N32 : Budget r1618Packed 1618 r1618Den 2304 32 2 := @join r1618Packed 1618 r1618Den 2304 16 16 1 1 r1618G144 r1618G145
private theorem r1618S2336N32 : Budget r1618Packed 1618 r1618Den 2336 32 2 := @join r1618Packed 1618 r1618Den 2336 16 16 1 1 r1618G146 r1618G147
private theorem r1618S2368N32 : Budget r1618Packed 1618 r1618Den 2368 32 2 := @join r1618Packed 1618 r1618Den 2368 16 16 1 1 r1618G148 r1618G149
private theorem r1618S2400N32 : Budget r1618Packed 1618 r1618Den 2400 32 2 := @join r1618Packed 1618 r1618Den 2400 16 16 1 1 r1618G150 r1618G151
private theorem r1618S2432N32 : Budget r1618Packed 1618 r1618Den 2432 32 2 := @join r1618Packed 1618 r1618Den 2432 16 16 1 1 r1618G152 r1618G153
private theorem r1618S2464N32 : Budget r1618Packed 1618 r1618Den 2464 32 2 := @join r1618Packed 1618 r1618Den 2464 16 16 1 1 r1618G154 r1618G155
private theorem r1618S2496N32 : Budget r1618Packed 1618 r1618Den 2496 32 2 := @join r1618Packed 1618 r1618Den 2496 16 16 1 1 r1618G156 r1618G157
private theorem r1618S2528N32 : Budget r1618Packed 1618 r1618Den 2528 32 2 := @join r1618Packed 1618 r1618Den 2528 16 16 1 1 r1618G158 r1618G159
private theorem r1618S2560N32 : Budget r1618Packed 1618 r1618Den 2560 32 2 := @join r1618Packed 1618 r1618Den 2560 16 16 1 1 r1618G160 r1618G161
private theorem r1618S2592N32 : Budget r1618Packed 1618 r1618Den 2592 32 2 := @join r1618Packed 1618 r1618Den 2592 16 16 1 1 r1618G162 r1618G163
private theorem r1618S2624N32 : Budget r1618Packed 1618 r1618Den 2624 32 2 := @join r1618Packed 1618 r1618Den 2624 16 16 1 1 r1618G164 r1618G165
private theorem r1618S2656N32 : Budget r1618Packed 1618 r1618Den 2656 32 2 := @join r1618Packed 1618 r1618Den 2656 16 16 1 1 r1618G166 r1618G167
private theorem r1618S2688N20 : Budget r1618Packed 1618 r1618Den 2688 20 1 := @join r1618Packed 1618 r1618Den 2688 16 4 1 0 r1618G168 r1618G169
private theorem r1618S2304N64 : Budget r1618Packed 1618 r1618Den 2304 64 4 := @join r1618Packed 1618 r1618Den 2304 32 32 2 2 r1618S2304N32 r1618S2336N32
private theorem r1618S2368N64 : Budget r1618Packed 1618 r1618Den 2368 64 4 := @join r1618Packed 1618 r1618Den 2368 32 32 2 2 r1618S2368N32 r1618S2400N32
private theorem r1618S2432N64 : Budget r1618Packed 1618 r1618Den 2432 64 4 := @join r1618Packed 1618 r1618Den 2432 32 32 2 2 r1618S2432N32 r1618S2464N32
private theorem r1618S2496N64 : Budget r1618Packed 1618 r1618Den 2496 64 4 := @join r1618Packed 1618 r1618Den 2496 32 32 2 2 r1618S2496N32 r1618S2528N32
private theorem r1618S2560N64 : Budget r1618Packed 1618 r1618Den 2560 64 4 := @join r1618Packed 1618 r1618Den 2560 32 32 2 2 r1618S2560N32 r1618S2592N32
private theorem r1618S2624N64 : Budget r1618Packed 1618 r1618Den 2624 64 4 := @join r1618Packed 1618 r1618Den 2624 32 32 2 2 r1618S2624N32 r1618S2656N32
private theorem r1618S2304N128 : Budget r1618Packed 1618 r1618Den 2304 128 8 := @join r1618Packed 1618 r1618Den 2304 64 64 4 4 r1618S2304N64 r1618S2368N64
private theorem r1618S2432N128 : Budget r1618Packed 1618 r1618Den 2432 128 8 := @join r1618Packed 1618 r1618Den 2432 64 64 4 4 r1618S2432N64 r1618S2496N64
private theorem r1618S2560N128 : Budget r1618Packed 1618 r1618Den 2560 128 8 := @join r1618Packed 1618 r1618Den 2560 64 64 4 4 r1618S2560N64 r1618S2624N64
private theorem r1618S2304N256 : Budget r1618Packed 1618 r1618Den 2304 256 16 := @join r1618Packed 1618 r1618Den 2304 128 128 8 8 r1618S2304N128 r1618S2432N128
private theorem r1618S2560N148 : Budget r1618Packed 1618 r1618Den 2560 148 9 := @join r1618Packed 1618 r1618Den 2560 128 20 8 1 r1618S2560N128 r1618S2688N20
private theorem r1618S2304N404 : Budget r1618Packed 1618 r1618Den 2304 404 25 := @join r1618Packed 1618 r1618Den 2304 256 148 16 9 r1618S2304N256 r1618S2560N148
theorem r1618Part3 : Budget r1618Packed 1618 r1618Den 2304 404 25 := r1618S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
