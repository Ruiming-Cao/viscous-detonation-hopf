import Round2uBatch2665Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2665G144 : Budget r2665Packed 2665 r2665Den 2304 16 1 := by decide +kernel
private theorem r2665G145 : Budget r2665Packed 2665 r2665Den 2320 16 1 := by decide +kernel
private theorem r2665G146 : Budget r2665Packed 2665 r2665Den 2336 16 1 := by decide +kernel
private theorem r2665G147 : Budget r2665Packed 2665 r2665Den 2352 16 1 := by decide +kernel
private theorem r2665G148 : Budget r2665Packed 2665 r2665Den 2368 16 1 := by decide +kernel
private theorem r2665G149 : Budget r2665Packed 2665 r2665Den 2384 16 27 := by decide +kernel
private theorem r2665G150 : Budget r2665Packed 2665 r2665Den 2400 16 35 := by decide +kernel
private theorem r2665G151 : Budget r2665Packed 2665 r2665Den 2416 16 22 := by decide +kernel
private theorem r2665G152 : Budget r2665Packed 2665 r2665Den 2432 16 17 := by decide +kernel
private theorem r2665G153 : Budget r2665Packed 2665 r2665Den 2448 16 15 := by decide +kernel
private theorem r2665G154 : Budget r2665Packed 2665 r2665Den 2464 16 10 := by decide +kernel
private theorem r2665G155 : Budget r2665Packed 2665 r2665Den 2480 16 20 := by decide +kernel
private theorem r2665G156 : Budget r2665Packed 2665 r2665Den 2496 16 11 := by decide +kernel
private theorem r2665G157 : Budget r2665Packed 2665 r2665Den 2512 16 32 := by decide +kernel
private theorem r2665G158 : Budget r2665Packed 2665 r2665Den 2528 16 27 := by decide +kernel
private theorem r2665G159 : Budget r2665Packed 2665 r2665Den 2544 16 47 := by decide +kernel
private theorem r2665G160 : Budget r2665Packed 2665 r2665Den 2560 16 21 := by decide +kernel
private theorem r2665G161 : Budget r2665Packed 2665 r2665Den 2576 16 44 := by decide +kernel
private theorem r2665G162 : Budget r2665Packed 2665 r2665Den 2592 16 82 := by decide +kernel
private theorem r2665G163 : Budget r2665Packed 2665 r2665Den 2608 16 45 := by decide +kernel
private theorem r2665G164 : Budget r2665Packed 2665 r2665Den 2624 16 89 := by decide +kernel
private theorem r2665G165 : Budget r2665Packed 2665 r2665Den 2640 16 91 := by decide +kernel
private theorem r2665G166 : Budget r2665Packed 2665 r2665Den 2656 16 200 := by decide +kernel
private theorem r2665G167 : Budget r2665Packed 2665 r2665Den 2672 16 108 := by decide +kernel
private theorem r2665G168 : Budget r2665Packed 2665 r2665Den 2688 16 4 := by decide +kernel
private theorem r2665G169 : Budget r2665Packed 2665 r2665Den 2704 4 0 := by decide +kernel
private theorem r2665S2304N32 : Budget r2665Packed 2665 r2665Den 2304 32 2 := @join r2665Packed 2665 r2665Den 2304 16 16 1 1 r2665G144 r2665G145
private theorem r2665S2336N32 : Budget r2665Packed 2665 r2665Den 2336 32 2 := @join r2665Packed 2665 r2665Den 2336 16 16 1 1 r2665G146 r2665G147
private theorem r2665S2368N32 : Budget r2665Packed 2665 r2665Den 2368 32 28 := @join r2665Packed 2665 r2665Den 2368 16 16 1 27 r2665G148 r2665G149
private theorem r2665S2400N32 : Budget r2665Packed 2665 r2665Den 2400 32 57 := @join r2665Packed 2665 r2665Den 2400 16 16 35 22 r2665G150 r2665G151
private theorem r2665S2432N32 : Budget r2665Packed 2665 r2665Den 2432 32 32 := @join r2665Packed 2665 r2665Den 2432 16 16 17 15 r2665G152 r2665G153
private theorem r2665S2464N32 : Budget r2665Packed 2665 r2665Den 2464 32 30 := @join r2665Packed 2665 r2665Den 2464 16 16 10 20 r2665G154 r2665G155
private theorem r2665S2496N32 : Budget r2665Packed 2665 r2665Den 2496 32 43 := @join r2665Packed 2665 r2665Den 2496 16 16 11 32 r2665G156 r2665G157
private theorem r2665S2528N32 : Budget r2665Packed 2665 r2665Den 2528 32 74 := @join r2665Packed 2665 r2665Den 2528 16 16 27 47 r2665G158 r2665G159
private theorem r2665S2560N32 : Budget r2665Packed 2665 r2665Den 2560 32 65 := @join r2665Packed 2665 r2665Den 2560 16 16 21 44 r2665G160 r2665G161
private theorem r2665S2592N32 : Budget r2665Packed 2665 r2665Den 2592 32 127 := @join r2665Packed 2665 r2665Den 2592 16 16 82 45 r2665G162 r2665G163
private theorem r2665S2624N32 : Budget r2665Packed 2665 r2665Den 2624 32 180 := @join r2665Packed 2665 r2665Den 2624 16 16 89 91 r2665G164 r2665G165
private theorem r2665S2656N32 : Budget r2665Packed 2665 r2665Den 2656 32 308 := @join r2665Packed 2665 r2665Den 2656 16 16 200 108 r2665G166 r2665G167
private theorem r2665S2688N20 : Budget r2665Packed 2665 r2665Den 2688 20 4 := @join r2665Packed 2665 r2665Den 2688 16 4 4 0 r2665G168 r2665G169
private theorem r2665S2304N64 : Budget r2665Packed 2665 r2665Den 2304 64 4 := @join r2665Packed 2665 r2665Den 2304 32 32 2 2 r2665S2304N32 r2665S2336N32
private theorem r2665S2368N64 : Budget r2665Packed 2665 r2665Den 2368 64 85 := @join r2665Packed 2665 r2665Den 2368 32 32 28 57 r2665S2368N32 r2665S2400N32
private theorem r2665S2432N64 : Budget r2665Packed 2665 r2665Den 2432 64 62 := @join r2665Packed 2665 r2665Den 2432 32 32 32 30 r2665S2432N32 r2665S2464N32
private theorem r2665S2496N64 : Budget r2665Packed 2665 r2665Den 2496 64 117 := @join r2665Packed 2665 r2665Den 2496 32 32 43 74 r2665S2496N32 r2665S2528N32
private theorem r2665S2560N64 : Budget r2665Packed 2665 r2665Den 2560 64 192 := @join r2665Packed 2665 r2665Den 2560 32 32 65 127 r2665S2560N32 r2665S2592N32
private theorem r2665S2624N64 : Budget r2665Packed 2665 r2665Den 2624 64 488 := @join r2665Packed 2665 r2665Den 2624 32 32 180 308 r2665S2624N32 r2665S2656N32
private theorem r2665S2304N128 : Budget r2665Packed 2665 r2665Den 2304 128 89 := @join r2665Packed 2665 r2665Den 2304 64 64 4 85 r2665S2304N64 r2665S2368N64
private theorem r2665S2432N128 : Budget r2665Packed 2665 r2665Den 2432 128 179 := @join r2665Packed 2665 r2665Den 2432 64 64 62 117 r2665S2432N64 r2665S2496N64
private theorem r2665S2560N128 : Budget r2665Packed 2665 r2665Den 2560 128 680 := @join r2665Packed 2665 r2665Den 2560 64 64 192 488 r2665S2560N64 r2665S2624N64
private theorem r2665S2304N256 : Budget r2665Packed 2665 r2665Den 2304 256 268 := @join r2665Packed 2665 r2665Den 2304 128 128 89 179 r2665S2304N128 r2665S2432N128
private theorem r2665S2560N148 : Budget r2665Packed 2665 r2665Den 2560 148 684 := @join r2665Packed 2665 r2665Den 2560 128 20 680 4 r2665S2560N128 r2665S2688N20
private theorem r2665S2304N404 : Budget r2665Packed 2665 r2665Den 2304 404 952 := @join r2665Packed 2665 r2665Den 2304 256 148 268 684 r2665S2304N256 r2665S2560N148
theorem r2665Part3 : Budget r2665Packed 2665 r2665Den 2304 404 952 := r2665S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
