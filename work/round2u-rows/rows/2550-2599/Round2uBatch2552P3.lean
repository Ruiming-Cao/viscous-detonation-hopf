import Round2uBatch2552Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2552G144 : Budget r2552Packed 2552 r2552Den 2304 16 1 := by decide +kernel
private theorem r2552G145 : Budget r2552Packed 2552 r2552Den 2320 16 1 := by decide +kernel
private theorem r2552G146 : Budget r2552Packed 2552 r2552Den 2336 16 1 := by decide +kernel
private theorem r2552G147 : Budget r2552Packed 2552 r2552Den 2352 16 1 := by decide +kernel
private theorem r2552G148 : Budget r2552Packed 2552 r2552Den 2368 16 1 := by decide +kernel
private theorem r2552G149 : Budget r2552Packed 2552 r2552Den 2384 16 20 := by decide +kernel
private theorem r2552G150 : Budget r2552Packed 2552 r2552Den 2400 16 23 := by decide +kernel
private theorem r2552G151 : Budget r2552Packed 2552 r2552Den 2416 16 21 := by decide +kernel
private theorem r2552G152 : Budget r2552Packed 2552 r2552Den 2432 16 17 := by decide +kernel
private theorem r2552G153 : Budget r2552Packed 2552 r2552Den 2448 16 14 := by decide +kernel
private theorem r2552G154 : Budget r2552Packed 2552 r2552Den 2464 16 9 := by decide +kernel
private theorem r2552G155 : Budget r2552Packed 2552 r2552Den 2480 16 13 := by decide +kernel
private theorem r2552G156 : Budget r2552Packed 2552 r2552Den 2496 16 26 := by decide +kernel
private theorem r2552G157 : Budget r2552Packed 2552 r2552Den 2512 16 14 := by decide +kernel
private theorem r2552G158 : Budget r2552Packed 2552 r2552Den 2528 16 18 := by decide +kernel
private theorem r2552G159 : Budget r2552Packed 2552 r2552Den 2544 16 22 := by decide +kernel
private theorem r2552G160 : Budget r2552Packed 2552 r2552Den 2560 16 52 := by decide +kernel
private theorem r2552G161 : Budget r2552Packed 2552 r2552Den 2576 16 30 := by decide +kernel
private theorem r2552G162 : Budget r2552Packed 2552 r2552Den 2592 16 39 := by decide +kernel
private theorem r2552G163 : Budget r2552Packed 2552 r2552Den 2608 16 123 := by decide +kernel
private theorem r2552G164 : Budget r2552Packed 2552 r2552Den 2624 16 59 := by decide +kernel
private theorem r2552G165 : Budget r2552Packed 2552 r2552Den 2640 16 70 := by decide +kernel
private theorem r2552G166 : Budget r2552Packed 2552 r2552Den 2656 16 112 := by decide +kernel
private theorem r2552G167 : Budget r2552Packed 2552 r2552Den 2672 16 108 := by decide +kernel
private theorem r2552G168 : Budget r2552Packed 2552 r2552Den 2688 16 3 := by decide +kernel
private theorem r2552G169 : Budget r2552Packed 2552 r2552Den 2704 4 0 := by decide +kernel
private theorem r2552S2304N32 : Budget r2552Packed 2552 r2552Den 2304 32 2 := @join r2552Packed 2552 r2552Den 2304 16 16 1 1 r2552G144 r2552G145
private theorem r2552S2336N32 : Budget r2552Packed 2552 r2552Den 2336 32 2 := @join r2552Packed 2552 r2552Den 2336 16 16 1 1 r2552G146 r2552G147
private theorem r2552S2368N32 : Budget r2552Packed 2552 r2552Den 2368 32 21 := @join r2552Packed 2552 r2552Den 2368 16 16 1 20 r2552G148 r2552G149
private theorem r2552S2400N32 : Budget r2552Packed 2552 r2552Den 2400 32 44 := @join r2552Packed 2552 r2552Den 2400 16 16 23 21 r2552G150 r2552G151
private theorem r2552S2432N32 : Budget r2552Packed 2552 r2552Den 2432 32 31 := @join r2552Packed 2552 r2552Den 2432 16 16 17 14 r2552G152 r2552G153
private theorem r2552S2464N32 : Budget r2552Packed 2552 r2552Den 2464 32 22 := @join r2552Packed 2552 r2552Den 2464 16 16 9 13 r2552G154 r2552G155
private theorem r2552S2496N32 : Budget r2552Packed 2552 r2552Den 2496 32 40 := @join r2552Packed 2552 r2552Den 2496 16 16 26 14 r2552G156 r2552G157
private theorem r2552S2528N32 : Budget r2552Packed 2552 r2552Den 2528 32 40 := @join r2552Packed 2552 r2552Den 2528 16 16 18 22 r2552G158 r2552G159
private theorem r2552S2560N32 : Budget r2552Packed 2552 r2552Den 2560 32 82 := @join r2552Packed 2552 r2552Den 2560 16 16 52 30 r2552G160 r2552G161
private theorem r2552S2592N32 : Budget r2552Packed 2552 r2552Den 2592 32 162 := @join r2552Packed 2552 r2552Den 2592 16 16 39 123 r2552G162 r2552G163
private theorem r2552S2624N32 : Budget r2552Packed 2552 r2552Den 2624 32 129 := @join r2552Packed 2552 r2552Den 2624 16 16 59 70 r2552G164 r2552G165
private theorem r2552S2656N32 : Budget r2552Packed 2552 r2552Den 2656 32 220 := @join r2552Packed 2552 r2552Den 2656 16 16 112 108 r2552G166 r2552G167
private theorem r2552S2688N20 : Budget r2552Packed 2552 r2552Den 2688 20 3 := @join r2552Packed 2552 r2552Den 2688 16 4 3 0 r2552G168 r2552G169
private theorem r2552S2304N64 : Budget r2552Packed 2552 r2552Den 2304 64 4 := @join r2552Packed 2552 r2552Den 2304 32 32 2 2 r2552S2304N32 r2552S2336N32
private theorem r2552S2368N64 : Budget r2552Packed 2552 r2552Den 2368 64 65 := @join r2552Packed 2552 r2552Den 2368 32 32 21 44 r2552S2368N32 r2552S2400N32
private theorem r2552S2432N64 : Budget r2552Packed 2552 r2552Den 2432 64 53 := @join r2552Packed 2552 r2552Den 2432 32 32 31 22 r2552S2432N32 r2552S2464N32
private theorem r2552S2496N64 : Budget r2552Packed 2552 r2552Den 2496 64 80 := @join r2552Packed 2552 r2552Den 2496 32 32 40 40 r2552S2496N32 r2552S2528N32
private theorem r2552S2560N64 : Budget r2552Packed 2552 r2552Den 2560 64 244 := @join r2552Packed 2552 r2552Den 2560 32 32 82 162 r2552S2560N32 r2552S2592N32
private theorem r2552S2624N64 : Budget r2552Packed 2552 r2552Den 2624 64 349 := @join r2552Packed 2552 r2552Den 2624 32 32 129 220 r2552S2624N32 r2552S2656N32
private theorem r2552S2304N128 : Budget r2552Packed 2552 r2552Den 2304 128 69 := @join r2552Packed 2552 r2552Den 2304 64 64 4 65 r2552S2304N64 r2552S2368N64
private theorem r2552S2432N128 : Budget r2552Packed 2552 r2552Den 2432 128 133 := @join r2552Packed 2552 r2552Den 2432 64 64 53 80 r2552S2432N64 r2552S2496N64
private theorem r2552S2560N128 : Budget r2552Packed 2552 r2552Den 2560 128 593 := @join r2552Packed 2552 r2552Den 2560 64 64 244 349 r2552S2560N64 r2552S2624N64
private theorem r2552S2304N256 : Budget r2552Packed 2552 r2552Den 2304 256 202 := @join r2552Packed 2552 r2552Den 2304 128 128 69 133 r2552S2304N128 r2552S2432N128
private theorem r2552S2560N148 : Budget r2552Packed 2552 r2552Den 2560 148 596 := @join r2552Packed 2552 r2552Den 2560 128 20 593 3 r2552S2560N128 r2552S2688N20
private theorem r2552S2304N404 : Budget r2552Packed 2552 r2552Den 2304 404 798 := @join r2552Packed 2552 r2552Den 2304 256 148 202 596 r2552S2304N256 r2552S2560N148
theorem r2552Part3 : Budget r2552Packed 2552 r2552Den 2304 404 798 := r2552S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
