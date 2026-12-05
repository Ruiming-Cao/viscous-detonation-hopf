import Round2uBatch1782Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1782G144 : Budget r1782Packed 1782 r1782Den 2304 16 1 := by decide +kernel
private theorem r1782G145 : Budget r1782Packed 1782 r1782Den 2320 16 1 := by decide +kernel
private theorem r1782G146 : Budget r1782Packed 1782 r1782Den 2336 16 1 := by decide +kernel
private theorem r1782G147 : Budget r1782Packed 1782 r1782Den 2352 16 1 := by decide +kernel
private theorem r1782G148 : Budget r1782Packed 1782 r1782Den 2368 16 1 := by decide +kernel
private theorem r1782G149 : Budget r1782Packed 1782 r1782Den 2384 16 1 := by decide +kernel
private theorem r1782G150 : Budget r1782Packed 1782 r1782Den 2400 16 1 := by decide +kernel
private theorem r1782G151 : Budget r1782Packed 1782 r1782Den 2416 16 1 := by decide +kernel
private theorem r1782G152 : Budget r1782Packed 1782 r1782Den 2432 16 1 := by decide +kernel
private theorem r1782G153 : Budget r1782Packed 1782 r1782Den 2448 16 1 := by decide +kernel
private theorem r1782G154 : Budget r1782Packed 1782 r1782Den 2464 16 1 := by decide +kernel
private theorem r1782G155 : Budget r1782Packed 1782 r1782Den 2480 16 1 := by decide +kernel
private theorem r1782G156 : Budget r1782Packed 1782 r1782Den 2496 16 1 := by decide +kernel
private theorem r1782G157 : Budget r1782Packed 1782 r1782Den 2512 16 1 := by decide +kernel
private theorem r1782G158 : Budget r1782Packed 1782 r1782Den 2528 16 1 := by decide +kernel
private theorem r1782G159 : Budget r1782Packed 1782 r1782Den 2544 16 1 := by decide +kernel
private theorem r1782G160 : Budget r1782Packed 1782 r1782Den 2560 16 1 := by decide +kernel
private theorem r1782G161 : Budget r1782Packed 1782 r1782Den 2576 16 1 := by decide +kernel
private theorem r1782G162 : Budget r1782Packed 1782 r1782Den 2592 16 1 := by decide +kernel
private theorem r1782G163 : Budget r1782Packed 1782 r1782Den 2608 16 1 := by decide +kernel
private theorem r1782G164 : Budget r1782Packed 1782 r1782Den 2624 16 1 := by decide +kernel
private theorem r1782G165 : Budget r1782Packed 1782 r1782Den 2640 16 1 := by decide +kernel
private theorem r1782G166 : Budget r1782Packed 1782 r1782Den 2656 16 1 := by decide +kernel
private theorem r1782G167 : Budget r1782Packed 1782 r1782Den 2672 16 1 := by decide +kernel
private theorem r1782G168 : Budget r1782Packed 1782 r1782Den 2688 16 1 := by decide +kernel
private theorem r1782G169 : Budget r1782Packed 1782 r1782Den 2704 4 0 := by decide +kernel
private theorem r1782S2304N32 : Budget r1782Packed 1782 r1782Den 2304 32 2 := @join r1782Packed 1782 r1782Den 2304 16 16 1 1 r1782G144 r1782G145
private theorem r1782S2336N32 : Budget r1782Packed 1782 r1782Den 2336 32 2 := @join r1782Packed 1782 r1782Den 2336 16 16 1 1 r1782G146 r1782G147
private theorem r1782S2368N32 : Budget r1782Packed 1782 r1782Den 2368 32 2 := @join r1782Packed 1782 r1782Den 2368 16 16 1 1 r1782G148 r1782G149
private theorem r1782S2400N32 : Budget r1782Packed 1782 r1782Den 2400 32 2 := @join r1782Packed 1782 r1782Den 2400 16 16 1 1 r1782G150 r1782G151
private theorem r1782S2432N32 : Budget r1782Packed 1782 r1782Den 2432 32 2 := @join r1782Packed 1782 r1782Den 2432 16 16 1 1 r1782G152 r1782G153
private theorem r1782S2464N32 : Budget r1782Packed 1782 r1782Den 2464 32 2 := @join r1782Packed 1782 r1782Den 2464 16 16 1 1 r1782G154 r1782G155
private theorem r1782S2496N32 : Budget r1782Packed 1782 r1782Den 2496 32 2 := @join r1782Packed 1782 r1782Den 2496 16 16 1 1 r1782G156 r1782G157
private theorem r1782S2528N32 : Budget r1782Packed 1782 r1782Den 2528 32 2 := @join r1782Packed 1782 r1782Den 2528 16 16 1 1 r1782G158 r1782G159
private theorem r1782S2560N32 : Budget r1782Packed 1782 r1782Den 2560 32 2 := @join r1782Packed 1782 r1782Den 2560 16 16 1 1 r1782G160 r1782G161
private theorem r1782S2592N32 : Budget r1782Packed 1782 r1782Den 2592 32 2 := @join r1782Packed 1782 r1782Den 2592 16 16 1 1 r1782G162 r1782G163
private theorem r1782S2624N32 : Budget r1782Packed 1782 r1782Den 2624 32 2 := @join r1782Packed 1782 r1782Den 2624 16 16 1 1 r1782G164 r1782G165
private theorem r1782S2656N32 : Budget r1782Packed 1782 r1782Den 2656 32 2 := @join r1782Packed 1782 r1782Den 2656 16 16 1 1 r1782G166 r1782G167
private theorem r1782S2688N20 : Budget r1782Packed 1782 r1782Den 2688 20 1 := @join r1782Packed 1782 r1782Den 2688 16 4 1 0 r1782G168 r1782G169
private theorem r1782S2304N64 : Budget r1782Packed 1782 r1782Den 2304 64 4 := @join r1782Packed 1782 r1782Den 2304 32 32 2 2 r1782S2304N32 r1782S2336N32
private theorem r1782S2368N64 : Budget r1782Packed 1782 r1782Den 2368 64 4 := @join r1782Packed 1782 r1782Den 2368 32 32 2 2 r1782S2368N32 r1782S2400N32
private theorem r1782S2432N64 : Budget r1782Packed 1782 r1782Den 2432 64 4 := @join r1782Packed 1782 r1782Den 2432 32 32 2 2 r1782S2432N32 r1782S2464N32
private theorem r1782S2496N64 : Budget r1782Packed 1782 r1782Den 2496 64 4 := @join r1782Packed 1782 r1782Den 2496 32 32 2 2 r1782S2496N32 r1782S2528N32
private theorem r1782S2560N64 : Budget r1782Packed 1782 r1782Den 2560 64 4 := @join r1782Packed 1782 r1782Den 2560 32 32 2 2 r1782S2560N32 r1782S2592N32
private theorem r1782S2624N64 : Budget r1782Packed 1782 r1782Den 2624 64 4 := @join r1782Packed 1782 r1782Den 2624 32 32 2 2 r1782S2624N32 r1782S2656N32
private theorem r1782S2304N128 : Budget r1782Packed 1782 r1782Den 2304 128 8 := @join r1782Packed 1782 r1782Den 2304 64 64 4 4 r1782S2304N64 r1782S2368N64
private theorem r1782S2432N128 : Budget r1782Packed 1782 r1782Den 2432 128 8 := @join r1782Packed 1782 r1782Den 2432 64 64 4 4 r1782S2432N64 r1782S2496N64
private theorem r1782S2560N128 : Budget r1782Packed 1782 r1782Den 2560 128 8 := @join r1782Packed 1782 r1782Den 2560 64 64 4 4 r1782S2560N64 r1782S2624N64
private theorem r1782S2304N256 : Budget r1782Packed 1782 r1782Den 2304 256 16 := @join r1782Packed 1782 r1782Den 2304 128 128 8 8 r1782S2304N128 r1782S2432N128
private theorem r1782S2560N148 : Budget r1782Packed 1782 r1782Den 2560 148 9 := @join r1782Packed 1782 r1782Den 2560 128 20 8 1 r1782S2560N128 r1782S2688N20
private theorem r1782S2304N404 : Budget r1782Packed 1782 r1782Den 2304 404 25 := @join r1782Packed 1782 r1782Den 2304 256 148 16 9 r1782S2304N256 r1782S2560N148
theorem r1782Part3 : Budget r1782Packed 1782 r1782Den 2304 404 25 := r1782S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
