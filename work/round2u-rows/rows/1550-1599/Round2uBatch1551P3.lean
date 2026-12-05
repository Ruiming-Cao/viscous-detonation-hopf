import Round2uBatch1551Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1551G144 : Budget r1551Packed 1551 r1551Den 2304 16 1 := by decide +kernel
private theorem r1551G145 : Budget r1551Packed 1551 r1551Den 2320 16 1 := by decide +kernel
private theorem r1551G146 : Budget r1551Packed 1551 r1551Den 2336 16 1 := by decide +kernel
private theorem r1551G147 : Budget r1551Packed 1551 r1551Den 2352 16 1 := by decide +kernel
private theorem r1551G148 : Budget r1551Packed 1551 r1551Den 2368 16 1 := by decide +kernel
private theorem r1551G149 : Budget r1551Packed 1551 r1551Den 2384 16 1 := by decide +kernel
private theorem r1551G150 : Budget r1551Packed 1551 r1551Den 2400 16 1 := by decide +kernel
private theorem r1551G151 : Budget r1551Packed 1551 r1551Den 2416 16 1 := by decide +kernel
private theorem r1551G152 : Budget r1551Packed 1551 r1551Den 2432 16 1 := by decide +kernel
private theorem r1551G153 : Budget r1551Packed 1551 r1551Den 2448 16 1 := by decide +kernel
private theorem r1551G154 : Budget r1551Packed 1551 r1551Den 2464 16 1 := by decide +kernel
private theorem r1551G155 : Budget r1551Packed 1551 r1551Den 2480 16 1 := by decide +kernel
private theorem r1551G156 : Budget r1551Packed 1551 r1551Den 2496 16 1 := by decide +kernel
private theorem r1551G157 : Budget r1551Packed 1551 r1551Den 2512 16 1 := by decide +kernel
private theorem r1551G158 : Budget r1551Packed 1551 r1551Den 2528 16 1 := by decide +kernel
private theorem r1551G159 : Budget r1551Packed 1551 r1551Den 2544 16 1 := by decide +kernel
private theorem r1551G160 : Budget r1551Packed 1551 r1551Den 2560 16 1 := by decide +kernel
private theorem r1551G161 : Budget r1551Packed 1551 r1551Den 2576 16 1 := by decide +kernel
private theorem r1551G162 : Budget r1551Packed 1551 r1551Den 2592 16 1 := by decide +kernel
private theorem r1551G163 : Budget r1551Packed 1551 r1551Den 2608 16 1 := by decide +kernel
private theorem r1551G164 : Budget r1551Packed 1551 r1551Den 2624 16 1 := by decide +kernel
private theorem r1551G165 : Budget r1551Packed 1551 r1551Den 2640 16 1 := by decide +kernel
private theorem r1551G166 : Budget r1551Packed 1551 r1551Den 2656 16 1 := by decide +kernel
private theorem r1551G167 : Budget r1551Packed 1551 r1551Den 2672 16 1 := by decide +kernel
private theorem r1551G168 : Budget r1551Packed 1551 r1551Den 2688 16 1 := by decide +kernel
private theorem r1551G169 : Budget r1551Packed 1551 r1551Den 2704 4 0 := by decide +kernel
private theorem r1551S2304N32 : Budget r1551Packed 1551 r1551Den 2304 32 2 := @join r1551Packed 1551 r1551Den 2304 16 16 1 1 r1551G144 r1551G145
private theorem r1551S2336N32 : Budget r1551Packed 1551 r1551Den 2336 32 2 := @join r1551Packed 1551 r1551Den 2336 16 16 1 1 r1551G146 r1551G147
private theorem r1551S2368N32 : Budget r1551Packed 1551 r1551Den 2368 32 2 := @join r1551Packed 1551 r1551Den 2368 16 16 1 1 r1551G148 r1551G149
private theorem r1551S2400N32 : Budget r1551Packed 1551 r1551Den 2400 32 2 := @join r1551Packed 1551 r1551Den 2400 16 16 1 1 r1551G150 r1551G151
private theorem r1551S2432N32 : Budget r1551Packed 1551 r1551Den 2432 32 2 := @join r1551Packed 1551 r1551Den 2432 16 16 1 1 r1551G152 r1551G153
private theorem r1551S2464N32 : Budget r1551Packed 1551 r1551Den 2464 32 2 := @join r1551Packed 1551 r1551Den 2464 16 16 1 1 r1551G154 r1551G155
private theorem r1551S2496N32 : Budget r1551Packed 1551 r1551Den 2496 32 2 := @join r1551Packed 1551 r1551Den 2496 16 16 1 1 r1551G156 r1551G157
private theorem r1551S2528N32 : Budget r1551Packed 1551 r1551Den 2528 32 2 := @join r1551Packed 1551 r1551Den 2528 16 16 1 1 r1551G158 r1551G159
private theorem r1551S2560N32 : Budget r1551Packed 1551 r1551Den 2560 32 2 := @join r1551Packed 1551 r1551Den 2560 16 16 1 1 r1551G160 r1551G161
private theorem r1551S2592N32 : Budget r1551Packed 1551 r1551Den 2592 32 2 := @join r1551Packed 1551 r1551Den 2592 16 16 1 1 r1551G162 r1551G163
private theorem r1551S2624N32 : Budget r1551Packed 1551 r1551Den 2624 32 2 := @join r1551Packed 1551 r1551Den 2624 16 16 1 1 r1551G164 r1551G165
private theorem r1551S2656N32 : Budget r1551Packed 1551 r1551Den 2656 32 2 := @join r1551Packed 1551 r1551Den 2656 16 16 1 1 r1551G166 r1551G167
private theorem r1551S2688N20 : Budget r1551Packed 1551 r1551Den 2688 20 1 := @join r1551Packed 1551 r1551Den 2688 16 4 1 0 r1551G168 r1551G169
private theorem r1551S2304N64 : Budget r1551Packed 1551 r1551Den 2304 64 4 := @join r1551Packed 1551 r1551Den 2304 32 32 2 2 r1551S2304N32 r1551S2336N32
private theorem r1551S2368N64 : Budget r1551Packed 1551 r1551Den 2368 64 4 := @join r1551Packed 1551 r1551Den 2368 32 32 2 2 r1551S2368N32 r1551S2400N32
private theorem r1551S2432N64 : Budget r1551Packed 1551 r1551Den 2432 64 4 := @join r1551Packed 1551 r1551Den 2432 32 32 2 2 r1551S2432N32 r1551S2464N32
private theorem r1551S2496N64 : Budget r1551Packed 1551 r1551Den 2496 64 4 := @join r1551Packed 1551 r1551Den 2496 32 32 2 2 r1551S2496N32 r1551S2528N32
private theorem r1551S2560N64 : Budget r1551Packed 1551 r1551Den 2560 64 4 := @join r1551Packed 1551 r1551Den 2560 32 32 2 2 r1551S2560N32 r1551S2592N32
private theorem r1551S2624N64 : Budget r1551Packed 1551 r1551Den 2624 64 4 := @join r1551Packed 1551 r1551Den 2624 32 32 2 2 r1551S2624N32 r1551S2656N32
private theorem r1551S2304N128 : Budget r1551Packed 1551 r1551Den 2304 128 8 := @join r1551Packed 1551 r1551Den 2304 64 64 4 4 r1551S2304N64 r1551S2368N64
private theorem r1551S2432N128 : Budget r1551Packed 1551 r1551Den 2432 128 8 := @join r1551Packed 1551 r1551Den 2432 64 64 4 4 r1551S2432N64 r1551S2496N64
private theorem r1551S2560N128 : Budget r1551Packed 1551 r1551Den 2560 128 8 := @join r1551Packed 1551 r1551Den 2560 64 64 4 4 r1551S2560N64 r1551S2624N64
private theorem r1551S2304N256 : Budget r1551Packed 1551 r1551Den 2304 256 16 := @join r1551Packed 1551 r1551Den 2304 128 128 8 8 r1551S2304N128 r1551S2432N128
private theorem r1551S2560N148 : Budget r1551Packed 1551 r1551Den 2560 148 9 := @join r1551Packed 1551 r1551Den 2560 128 20 8 1 r1551S2560N128 r1551S2688N20
private theorem r1551S2304N404 : Budget r1551Packed 1551 r1551Den 2304 404 25 := @join r1551Packed 1551 r1551Den 2304 256 148 16 9 r1551S2304N256 r1551S2560N148
theorem r1551Part3 : Budget r1551Packed 1551 r1551Den 2304 404 25 := r1551S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
