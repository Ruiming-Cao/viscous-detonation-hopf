import Round2uBatch1665Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1665G144 : Budget r1665Packed 1665 r1665Den 2304 16 1 := by decide +kernel
private theorem r1665G145 : Budget r1665Packed 1665 r1665Den 2320 16 1 := by decide +kernel
private theorem r1665G146 : Budget r1665Packed 1665 r1665Den 2336 16 1 := by decide +kernel
private theorem r1665G147 : Budget r1665Packed 1665 r1665Den 2352 16 1 := by decide +kernel
private theorem r1665G148 : Budget r1665Packed 1665 r1665Den 2368 16 1 := by decide +kernel
private theorem r1665G149 : Budget r1665Packed 1665 r1665Den 2384 16 1 := by decide +kernel
private theorem r1665G150 : Budget r1665Packed 1665 r1665Den 2400 16 1 := by decide +kernel
private theorem r1665G151 : Budget r1665Packed 1665 r1665Den 2416 16 1 := by decide +kernel
private theorem r1665G152 : Budget r1665Packed 1665 r1665Den 2432 16 1 := by decide +kernel
private theorem r1665G153 : Budget r1665Packed 1665 r1665Den 2448 16 1 := by decide +kernel
private theorem r1665G154 : Budget r1665Packed 1665 r1665Den 2464 16 1 := by decide +kernel
private theorem r1665G155 : Budget r1665Packed 1665 r1665Den 2480 16 1 := by decide +kernel
private theorem r1665G156 : Budget r1665Packed 1665 r1665Den 2496 16 1 := by decide +kernel
private theorem r1665G157 : Budget r1665Packed 1665 r1665Den 2512 16 1 := by decide +kernel
private theorem r1665G158 : Budget r1665Packed 1665 r1665Den 2528 16 1 := by decide +kernel
private theorem r1665G159 : Budget r1665Packed 1665 r1665Den 2544 16 1 := by decide +kernel
private theorem r1665G160 : Budget r1665Packed 1665 r1665Den 2560 16 1 := by decide +kernel
private theorem r1665G161 : Budget r1665Packed 1665 r1665Den 2576 16 1 := by decide +kernel
private theorem r1665G162 : Budget r1665Packed 1665 r1665Den 2592 16 1 := by decide +kernel
private theorem r1665G163 : Budget r1665Packed 1665 r1665Den 2608 16 1 := by decide +kernel
private theorem r1665G164 : Budget r1665Packed 1665 r1665Den 2624 16 1 := by decide +kernel
private theorem r1665G165 : Budget r1665Packed 1665 r1665Den 2640 16 1 := by decide +kernel
private theorem r1665G166 : Budget r1665Packed 1665 r1665Den 2656 16 1 := by decide +kernel
private theorem r1665G167 : Budget r1665Packed 1665 r1665Den 2672 16 1 := by decide +kernel
private theorem r1665G168 : Budget r1665Packed 1665 r1665Den 2688 16 1 := by decide +kernel
private theorem r1665G169 : Budget r1665Packed 1665 r1665Den 2704 4 0 := by decide +kernel
private theorem r1665S2304N32 : Budget r1665Packed 1665 r1665Den 2304 32 2 := @join r1665Packed 1665 r1665Den 2304 16 16 1 1 r1665G144 r1665G145
private theorem r1665S2336N32 : Budget r1665Packed 1665 r1665Den 2336 32 2 := @join r1665Packed 1665 r1665Den 2336 16 16 1 1 r1665G146 r1665G147
private theorem r1665S2368N32 : Budget r1665Packed 1665 r1665Den 2368 32 2 := @join r1665Packed 1665 r1665Den 2368 16 16 1 1 r1665G148 r1665G149
private theorem r1665S2400N32 : Budget r1665Packed 1665 r1665Den 2400 32 2 := @join r1665Packed 1665 r1665Den 2400 16 16 1 1 r1665G150 r1665G151
private theorem r1665S2432N32 : Budget r1665Packed 1665 r1665Den 2432 32 2 := @join r1665Packed 1665 r1665Den 2432 16 16 1 1 r1665G152 r1665G153
private theorem r1665S2464N32 : Budget r1665Packed 1665 r1665Den 2464 32 2 := @join r1665Packed 1665 r1665Den 2464 16 16 1 1 r1665G154 r1665G155
private theorem r1665S2496N32 : Budget r1665Packed 1665 r1665Den 2496 32 2 := @join r1665Packed 1665 r1665Den 2496 16 16 1 1 r1665G156 r1665G157
private theorem r1665S2528N32 : Budget r1665Packed 1665 r1665Den 2528 32 2 := @join r1665Packed 1665 r1665Den 2528 16 16 1 1 r1665G158 r1665G159
private theorem r1665S2560N32 : Budget r1665Packed 1665 r1665Den 2560 32 2 := @join r1665Packed 1665 r1665Den 2560 16 16 1 1 r1665G160 r1665G161
private theorem r1665S2592N32 : Budget r1665Packed 1665 r1665Den 2592 32 2 := @join r1665Packed 1665 r1665Den 2592 16 16 1 1 r1665G162 r1665G163
private theorem r1665S2624N32 : Budget r1665Packed 1665 r1665Den 2624 32 2 := @join r1665Packed 1665 r1665Den 2624 16 16 1 1 r1665G164 r1665G165
private theorem r1665S2656N32 : Budget r1665Packed 1665 r1665Den 2656 32 2 := @join r1665Packed 1665 r1665Den 2656 16 16 1 1 r1665G166 r1665G167
private theorem r1665S2688N20 : Budget r1665Packed 1665 r1665Den 2688 20 1 := @join r1665Packed 1665 r1665Den 2688 16 4 1 0 r1665G168 r1665G169
private theorem r1665S2304N64 : Budget r1665Packed 1665 r1665Den 2304 64 4 := @join r1665Packed 1665 r1665Den 2304 32 32 2 2 r1665S2304N32 r1665S2336N32
private theorem r1665S2368N64 : Budget r1665Packed 1665 r1665Den 2368 64 4 := @join r1665Packed 1665 r1665Den 2368 32 32 2 2 r1665S2368N32 r1665S2400N32
private theorem r1665S2432N64 : Budget r1665Packed 1665 r1665Den 2432 64 4 := @join r1665Packed 1665 r1665Den 2432 32 32 2 2 r1665S2432N32 r1665S2464N32
private theorem r1665S2496N64 : Budget r1665Packed 1665 r1665Den 2496 64 4 := @join r1665Packed 1665 r1665Den 2496 32 32 2 2 r1665S2496N32 r1665S2528N32
private theorem r1665S2560N64 : Budget r1665Packed 1665 r1665Den 2560 64 4 := @join r1665Packed 1665 r1665Den 2560 32 32 2 2 r1665S2560N32 r1665S2592N32
private theorem r1665S2624N64 : Budget r1665Packed 1665 r1665Den 2624 64 4 := @join r1665Packed 1665 r1665Den 2624 32 32 2 2 r1665S2624N32 r1665S2656N32
private theorem r1665S2304N128 : Budget r1665Packed 1665 r1665Den 2304 128 8 := @join r1665Packed 1665 r1665Den 2304 64 64 4 4 r1665S2304N64 r1665S2368N64
private theorem r1665S2432N128 : Budget r1665Packed 1665 r1665Den 2432 128 8 := @join r1665Packed 1665 r1665Den 2432 64 64 4 4 r1665S2432N64 r1665S2496N64
private theorem r1665S2560N128 : Budget r1665Packed 1665 r1665Den 2560 128 8 := @join r1665Packed 1665 r1665Den 2560 64 64 4 4 r1665S2560N64 r1665S2624N64
private theorem r1665S2304N256 : Budget r1665Packed 1665 r1665Den 2304 256 16 := @join r1665Packed 1665 r1665Den 2304 128 128 8 8 r1665S2304N128 r1665S2432N128
private theorem r1665S2560N148 : Budget r1665Packed 1665 r1665Den 2560 148 9 := @join r1665Packed 1665 r1665Den 2560 128 20 8 1 r1665S2560N128 r1665S2688N20
private theorem r1665S2304N404 : Budget r1665Packed 1665 r1665Den 2304 404 25 := @join r1665Packed 1665 r1665Den 2304 256 148 16 9 r1665S2304N256 r1665S2560N148
theorem r1665Part3 : Budget r1665Packed 1665 r1665Den 2304 404 25 := r1665S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
