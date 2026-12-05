import Round2uBatch1917Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1917G144 : Budget r1917Packed 1917 r1917Den 2304 16 1 := by decide +kernel
private theorem r1917G145 : Budget r1917Packed 1917 r1917Den 2320 16 1 := by decide +kernel
private theorem r1917G146 : Budget r1917Packed 1917 r1917Den 2336 16 1 := by decide +kernel
private theorem r1917G147 : Budget r1917Packed 1917 r1917Den 2352 16 1 := by decide +kernel
private theorem r1917G148 : Budget r1917Packed 1917 r1917Den 2368 16 1 := by decide +kernel
private theorem r1917G149 : Budget r1917Packed 1917 r1917Den 2384 16 1 := by decide +kernel
private theorem r1917G150 : Budget r1917Packed 1917 r1917Den 2400 16 1 := by decide +kernel
private theorem r1917G151 : Budget r1917Packed 1917 r1917Den 2416 16 1 := by decide +kernel
private theorem r1917G152 : Budget r1917Packed 1917 r1917Den 2432 16 1 := by decide +kernel
private theorem r1917G153 : Budget r1917Packed 1917 r1917Den 2448 16 1 := by decide +kernel
private theorem r1917G154 : Budget r1917Packed 1917 r1917Den 2464 16 1 := by decide +kernel
private theorem r1917G155 : Budget r1917Packed 1917 r1917Den 2480 16 1 := by decide +kernel
private theorem r1917G156 : Budget r1917Packed 1917 r1917Den 2496 16 1 := by decide +kernel
private theorem r1917G157 : Budget r1917Packed 1917 r1917Den 2512 16 1 := by decide +kernel
private theorem r1917G158 : Budget r1917Packed 1917 r1917Den 2528 16 1 := by decide +kernel
private theorem r1917G159 : Budget r1917Packed 1917 r1917Den 2544 16 1 := by decide +kernel
private theorem r1917G160 : Budget r1917Packed 1917 r1917Den 2560 16 1 := by decide +kernel
private theorem r1917G161 : Budget r1917Packed 1917 r1917Den 2576 16 1 := by decide +kernel
private theorem r1917G162 : Budget r1917Packed 1917 r1917Den 2592 16 1 := by decide +kernel
private theorem r1917G163 : Budget r1917Packed 1917 r1917Den 2608 16 1 := by decide +kernel
private theorem r1917G164 : Budget r1917Packed 1917 r1917Den 2624 16 1 := by decide +kernel
private theorem r1917G165 : Budget r1917Packed 1917 r1917Den 2640 16 1 := by decide +kernel
private theorem r1917G166 : Budget r1917Packed 1917 r1917Den 2656 16 1 := by decide +kernel
private theorem r1917G167 : Budget r1917Packed 1917 r1917Den 2672 16 1 := by decide +kernel
private theorem r1917G168 : Budget r1917Packed 1917 r1917Den 2688 16 1 := by decide +kernel
private theorem r1917G169 : Budget r1917Packed 1917 r1917Den 2704 4 0 := by decide +kernel
private theorem r1917S2304N32 : Budget r1917Packed 1917 r1917Den 2304 32 2 := @join r1917Packed 1917 r1917Den 2304 16 16 1 1 r1917G144 r1917G145
private theorem r1917S2336N32 : Budget r1917Packed 1917 r1917Den 2336 32 2 := @join r1917Packed 1917 r1917Den 2336 16 16 1 1 r1917G146 r1917G147
private theorem r1917S2368N32 : Budget r1917Packed 1917 r1917Den 2368 32 2 := @join r1917Packed 1917 r1917Den 2368 16 16 1 1 r1917G148 r1917G149
private theorem r1917S2400N32 : Budget r1917Packed 1917 r1917Den 2400 32 2 := @join r1917Packed 1917 r1917Den 2400 16 16 1 1 r1917G150 r1917G151
private theorem r1917S2432N32 : Budget r1917Packed 1917 r1917Den 2432 32 2 := @join r1917Packed 1917 r1917Den 2432 16 16 1 1 r1917G152 r1917G153
private theorem r1917S2464N32 : Budget r1917Packed 1917 r1917Den 2464 32 2 := @join r1917Packed 1917 r1917Den 2464 16 16 1 1 r1917G154 r1917G155
private theorem r1917S2496N32 : Budget r1917Packed 1917 r1917Den 2496 32 2 := @join r1917Packed 1917 r1917Den 2496 16 16 1 1 r1917G156 r1917G157
private theorem r1917S2528N32 : Budget r1917Packed 1917 r1917Den 2528 32 2 := @join r1917Packed 1917 r1917Den 2528 16 16 1 1 r1917G158 r1917G159
private theorem r1917S2560N32 : Budget r1917Packed 1917 r1917Den 2560 32 2 := @join r1917Packed 1917 r1917Den 2560 16 16 1 1 r1917G160 r1917G161
private theorem r1917S2592N32 : Budget r1917Packed 1917 r1917Den 2592 32 2 := @join r1917Packed 1917 r1917Den 2592 16 16 1 1 r1917G162 r1917G163
private theorem r1917S2624N32 : Budget r1917Packed 1917 r1917Den 2624 32 2 := @join r1917Packed 1917 r1917Den 2624 16 16 1 1 r1917G164 r1917G165
private theorem r1917S2656N32 : Budget r1917Packed 1917 r1917Den 2656 32 2 := @join r1917Packed 1917 r1917Den 2656 16 16 1 1 r1917G166 r1917G167
private theorem r1917S2688N20 : Budget r1917Packed 1917 r1917Den 2688 20 1 := @join r1917Packed 1917 r1917Den 2688 16 4 1 0 r1917G168 r1917G169
private theorem r1917S2304N64 : Budget r1917Packed 1917 r1917Den 2304 64 4 := @join r1917Packed 1917 r1917Den 2304 32 32 2 2 r1917S2304N32 r1917S2336N32
private theorem r1917S2368N64 : Budget r1917Packed 1917 r1917Den 2368 64 4 := @join r1917Packed 1917 r1917Den 2368 32 32 2 2 r1917S2368N32 r1917S2400N32
private theorem r1917S2432N64 : Budget r1917Packed 1917 r1917Den 2432 64 4 := @join r1917Packed 1917 r1917Den 2432 32 32 2 2 r1917S2432N32 r1917S2464N32
private theorem r1917S2496N64 : Budget r1917Packed 1917 r1917Den 2496 64 4 := @join r1917Packed 1917 r1917Den 2496 32 32 2 2 r1917S2496N32 r1917S2528N32
private theorem r1917S2560N64 : Budget r1917Packed 1917 r1917Den 2560 64 4 := @join r1917Packed 1917 r1917Den 2560 32 32 2 2 r1917S2560N32 r1917S2592N32
private theorem r1917S2624N64 : Budget r1917Packed 1917 r1917Den 2624 64 4 := @join r1917Packed 1917 r1917Den 2624 32 32 2 2 r1917S2624N32 r1917S2656N32
private theorem r1917S2304N128 : Budget r1917Packed 1917 r1917Den 2304 128 8 := @join r1917Packed 1917 r1917Den 2304 64 64 4 4 r1917S2304N64 r1917S2368N64
private theorem r1917S2432N128 : Budget r1917Packed 1917 r1917Den 2432 128 8 := @join r1917Packed 1917 r1917Den 2432 64 64 4 4 r1917S2432N64 r1917S2496N64
private theorem r1917S2560N128 : Budget r1917Packed 1917 r1917Den 2560 128 8 := @join r1917Packed 1917 r1917Den 2560 64 64 4 4 r1917S2560N64 r1917S2624N64
private theorem r1917S2304N256 : Budget r1917Packed 1917 r1917Den 2304 256 16 := @join r1917Packed 1917 r1917Den 2304 128 128 8 8 r1917S2304N128 r1917S2432N128
private theorem r1917S2560N148 : Budget r1917Packed 1917 r1917Den 2560 148 9 := @join r1917Packed 1917 r1917Den 2560 128 20 8 1 r1917S2560N128 r1917S2688N20
private theorem r1917S2304N404 : Budget r1917Packed 1917 r1917Den 2304 404 25 := @join r1917Packed 1917 r1917Den 2304 256 148 16 9 r1917S2304N256 r1917S2560N148
theorem r1917Part3 : Budget r1917Packed 1917 r1917Den 2304 404 25 := r1917S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
