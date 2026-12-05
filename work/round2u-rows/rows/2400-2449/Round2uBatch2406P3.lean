import Round2uBatch2406Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2406G144 : Budget r2406Packed 2406 r2406Den 2304 16 1 := by decide +kernel
private theorem r2406G145 : Budget r2406Packed 2406 r2406Den 2320 16 1 := by decide +kernel
private theorem r2406G146 : Budget r2406Packed 2406 r2406Den 2336 16 1 := by decide +kernel
private theorem r2406G147 : Budget r2406Packed 2406 r2406Den 2352 16 1 := by decide +kernel
private theorem r2406G148 : Budget r2406Packed 2406 r2406Den 2368 16 5 := by decide +kernel
private theorem r2406G149 : Budget r2406Packed 2406 r2406Den 2384 16 84 := by decide +kernel
private theorem r2406G150 : Budget r2406Packed 2406 r2406Den 2400 16 63 := by decide +kernel
private theorem r2406G151 : Budget r2406Packed 2406 r2406Den 2416 16 38 := by decide +kernel
private theorem r2406G152 : Budget r2406Packed 2406 r2406Den 2432 16 54 := by decide +kernel
private theorem r2406G153 : Budget r2406Packed 2406 r2406Den 2448 16 31 := by decide +kernel
private theorem r2406G154 : Budget r2406Packed 2406 r2406Den 2464 16 20 := by decide +kernel
private theorem r2406G155 : Budget r2406Packed 2406 r2406Den 2480 16 16 := by decide +kernel
private theorem r2406G156 : Budget r2406Packed 2406 r2406Den 2496 16 54 := by decide +kernel
private theorem r2406G157 : Budget r2406Packed 2406 r2406Den 2512 16 33 := by decide +kernel
private theorem r2406G158 : Budget r2406Packed 2406 r2406Den 2528 16 48 := by decide +kernel
private theorem r2406G159 : Budget r2406Packed 2406 r2406Den 2544 16 55 := by decide +kernel
private theorem r2406G160 : Budget r2406Packed 2406 r2406Den 2560 16 56 := by decide +kernel
private theorem r2406G161 : Budget r2406Packed 2406 r2406Den 2576 16 73 := by decide +kernel
private theorem r2406G162 : Budget r2406Packed 2406 r2406Den 2592 16 114 := by decide +kernel
private theorem r2406G163 : Budget r2406Packed 2406 r2406Den 2608 16 135 := by decide +kernel
private theorem r2406G164 : Budget r2406Packed 2406 r2406Den 2624 16 172 := by decide +kernel
private theorem r2406G165 : Budget r2406Packed 2406 r2406Den 2640 16 228 := by decide +kernel
private theorem r2406G166 : Budget r2406Packed 2406 r2406Den 2656 16 331 := by decide +kernel
private theorem r2406G167 : Budget r2406Packed 2406 r2406Den 2672 16 287 := by decide +kernel
private theorem r2406G168 : Budget r2406Packed 2406 r2406Den 2688 16 8 := by decide +kernel
private theorem r2406G169 : Budget r2406Packed 2406 r2406Den 2704 4 0 := by decide +kernel
private theorem r2406S2304N32 : Budget r2406Packed 2406 r2406Den 2304 32 2 := @join r2406Packed 2406 r2406Den 2304 16 16 1 1 r2406G144 r2406G145
private theorem r2406S2336N32 : Budget r2406Packed 2406 r2406Den 2336 32 2 := @join r2406Packed 2406 r2406Den 2336 16 16 1 1 r2406G146 r2406G147
private theorem r2406S2368N32 : Budget r2406Packed 2406 r2406Den 2368 32 89 := @join r2406Packed 2406 r2406Den 2368 16 16 5 84 r2406G148 r2406G149
private theorem r2406S2400N32 : Budget r2406Packed 2406 r2406Den 2400 32 101 := @join r2406Packed 2406 r2406Den 2400 16 16 63 38 r2406G150 r2406G151
private theorem r2406S2432N32 : Budget r2406Packed 2406 r2406Den 2432 32 85 := @join r2406Packed 2406 r2406Den 2432 16 16 54 31 r2406G152 r2406G153
private theorem r2406S2464N32 : Budget r2406Packed 2406 r2406Den 2464 32 36 := @join r2406Packed 2406 r2406Den 2464 16 16 20 16 r2406G154 r2406G155
private theorem r2406S2496N32 : Budget r2406Packed 2406 r2406Den 2496 32 87 := @join r2406Packed 2406 r2406Den 2496 16 16 54 33 r2406G156 r2406G157
private theorem r2406S2528N32 : Budget r2406Packed 2406 r2406Den 2528 32 103 := @join r2406Packed 2406 r2406Den 2528 16 16 48 55 r2406G158 r2406G159
private theorem r2406S2560N32 : Budget r2406Packed 2406 r2406Den 2560 32 129 := @join r2406Packed 2406 r2406Den 2560 16 16 56 73 r2406G160 r2406G161
private theorem r2406S2592N32 : Budget r2406Packed 2406 r2406Den 2592 32 249 := @join r2406Packed 2406 r2406Den 2592 16 16 114 135 r2406G162 r2406G163
private theorem r2406S2624N32 : Budget r2406Packed 2406 r2406Den 2624 32 400 := @join r2406Packed 2406 r2406Den 2624 16 16 172 228 r2406G164 r2406G165
private theorem r2406S2656N32 : Budget r2406Packed 2406 r2406Den 2656 32 618 := @join r2406Packed 2406 r2406Den 2656 16 16 331 287 r2406G166 r2406G167
private theorem r2406S2688N20 : Budget r2406Packed 2406 r2406Den 2688 20 8 := @join r2406Packed 2406 r2406Den 2688 16 4 8 0 r2406G168 r2406G169
private theorem r2406S2304N64 : Budget r2406Packed 2406 r2406Den 2304 64 4 := @join r2406Packed 2406 r2406Den 2304 32 32 2 2 r2406S2304N32 r2406S2336N32
private theorem r2406S2368N64 : Budget r2406Packed 2406 r2406Den 2368 64 190 := @join r2406Packed 2406 r2406Den 2368 32 32 89 101 r2406S2368N32 r2406S2400N32
private theorem r2406S2432N64 : Budget r2406Packed 2406 r2406Den 2432 64 121 := @join r2406Packed 2406 r2406Den 2432 32 32 85 36 r2406S2432N32 r2406S2464N32
private theorem r2406S2496N64 : Budget r2406Packed 2406 r2406Den 2496 64 190 := @join r2406Packed 2406 r2406Den 2496 32 32 87 103 r2406S2496N32 r2406S2528N32
private theorem r2406S2560N64 : Budget r2406Packed 2406 r2406Den 2560 64 378 := @join r2406Packed 2406 r2406Den 2560 32 32 129 249 r2406S2560N32 r2406S2592N32
private theorem r2406S2624N64 : Budget r2406Packed 2406 r2406Den 2624 64 1018 := @join r2406Packed 2406 r2406Den 2624 32 32 400 618 r2406S2624N32 r2406S2656N32
private theorem r2406S2304N128 : Budget r2406Packed 2406 r2406Den 2304 128 194 := @join r2406Packed 2406 r2406Den 2304 64 64 4 190 r2406S2304N64 r2406S2368N64
private theorem r2406S2432N128 : Budget r2406Packed 2406 r2406Den 2432 128 311 := @join r2406Packed 2406 r2406Den 2432 64 64 121 190 r2406S2432N64 r2406S2496N64
private theorem r2406S2560N128 : Budget r2406Packed 2406 r2406Den 2560 128 1396 := @join r2406Packed 2406 r2406Den 2560 64 64 378 1018 r2406S2560N64 r2406S2624N64
private theorem r2406S2304N256 : Budget r2406Packed 2406 r2406Den 2304 256 505 := @join r2406Packed 2406 r2406Den 2304 128 128 194 311 r2406S2304N128 r2406S2432N128
private theorem r2406S2560N148 : Budget r2406Packed 2406 r2406Den 2560 148 1404 := @join r2406Packed 2406 r2406Den 2560 128 20 1396 8 r2406S2560N128 r2406S2688N20
private theorem r2406S2304N404 : Budget r2406Packed 2406 r2406Den 2304 404 1909 := @join r2406Packed 2406 r2406Den 2304 256 148 505 1404 r2406S2304N256 r2406S2560N148
theorem r2406Part3 : Budget r2406Packed 2406 r2406Den 2304 404 1909 := r2406S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
