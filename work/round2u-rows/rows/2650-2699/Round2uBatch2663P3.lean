import Round2uBatch2663Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2663G144 : Budget r2663Packed 2663 r2663Den 2304 16 1 := by decide +kernel
private theorem r2663G145 : Budget r2663Packed 2663 r2663Den 2320 16 1 := by decide +kernel
private theorem r2663G146 : Budget r2663Packed 2663 r2663Den 2336 16 1 := by decide +kernel
private theorem r2663G147 : Budget r2663Packed 2663 r2663Den 2352 16 1 := by decide +kernel
private theorem r2663G148 : Budget r2663Packed 2663 r2663Den 2368 16 1 := by decide +kernel
private theorem r2663G149 : Budget r2663Packed 2663 r2663Den 2384 16 14 := by decide +kernel
private theorem r2663G150 : Budget r2663Packed 2663 r2663Den 2400 16 17 := by decide +kernel
private theorem r2663G151 : Budget r2663Packed 2663 r2663Den 2416 16 10 := by decide +kernel
private theorem r2663G152 : Budget r2663Packed 2663 r2663Den 2432 16 16 := by decide +kernel
private theorem r2663G153 : Budget r2663Packed 2663 r2663Den 2448 16 10 := by decide +kernel
private theorem r2663G154 : Budget r2663Packed 2663 r2663Den 2464 16 8 := by decide +kernel
private theorem r2663G155 : Budget r2663Packed 2663 r2663Den 2480 16 7 := by decide +kernel
private theorem r2663G156 : Budget r2663Packed 2663 r2663Den 2496 16 9 := by decide +kernel
private theorem r2663G157 : Budget r2663Packed 2663 r2663Den 2512 16 8 := by decide +kernel
private theorem r2663G158 : Budget r2663Packed 2663 r2663Den 2528 16 8 := by decide +kernel
private theorem r2663G159 : Budget r2663Packed 2663 r2663Den 2544 16 25 := by decide +kernel
private theorem r2663G160 : Budget r2663Packed 2663 r2663Den 2560 16 16 := by decide +kernel
private theorem r2663G161 : Budget r2663Packed 2663 r2663Den 2576 16 41 := by decide +kernel
private theorem r2663G162 : Budget r2663Packed 2663 r2663Den 2592 16 72 := by decide +kernel
private theorem r2663G163 : Budget r2663Packed 2663 r2663Den 2608 16 70 := by decide +kernel
private theorem r2663G164 : Budget r2663Packed 2663 r2663Den 2624 16 132 := by decide +kernel
private theorem r2663G165 : Budget r2663Packed 2663 r2663Den 2640 16 318 := by decide +kernel
private theorem r2663G166 : Budget r2663Packed 2663 r2663Den 2656 16 90 := by decide +kernel
private theorem r2663G167 : Budget r2663Packed 2663 r2663Den 2672 16 77 := by decide +kernel
private theorem r2663G168 : Budget r2663Packed 2663 r2663Den 2688 16 3 := by decide +kernel
private theorem r2663G169 : Budget r2663Packed 2663 r2663Den 2704 4 0 := by decide +kernel
private theorem r2663S2304N32 : Budget r2663Packed 2663 r2663Den 2304 32 2 := @join r2663Packed 2663 r2663Den 2304 16 16 1 1 r2663G144 r2663G145
private theorem r2663S2336N32 : Budget r2663Packed 2663 r2663Den 2336 32 2 := @join r2663Packed 2663 r2663Den 2336 16 16 1 1 r2663G146 r2663G147
private theorem r2663S2368N32 : Budget r2663Packed 2663 r2663Den 2368 32 15 := @join r2663Packed 2663 r2663Den 2368 16 16 1 14 r2663G148 r2663G149
private theorem r2663S2400N32 : Budget r2663Packed 2663 r2663Den 2400 32 27 := @join r2663Packed 2663 r2663Den 2400 16 16 17 10 r2663G150 r2663G151
private theorem r2663S2432N32 : Budget r2663Packed 2663 r2663Den 2432 32 26 := @join r2663Packed 2663 r2663Den 2432 16 16 16 10 r2663G152 r2663G153
private theorem r2663S2464N32 : Budget r2663Packed 2663 r2663Den 2464 32 15 := @join r2663Packed 2663 r2663Den 2464 16 16 8 7 r2663G154 r2663G155
private theorem r2663S2496N32 : Budget r2663Packed 2663 r2663Den 2496 32 17 := @join r2663Packed 2663 r2663Den 2496 16 16 9 8 r2663G156 r2663G157
private theorem r2663S2528N32 : Budget r2663Packed 2663 r2663Den 2528 32 33 := @join r2663Packed 2663 r2663Den 2528 16 16 8 25 r2663G158 r2663G159
private theorem r2663S2560N32 : Budget r2663Packed 2663 r2663Den 2560 32 57 := @join r2663Packed 2663 r2663Den 2560 16 16 16 41 r2663G160 r2663G161
private theorem r2663S2592N32 : Budget r2663Packed 2663 r2663Den 2592 32 142 := @join r2663Packed 2663 r2663Den 2592 16 16 72 70 r2663G162 r2663G163
private theorem r2663S2624N32 : Budget r2663Packed 2663 r2663Den 2624 32 450 := @join r2663Packed 2663 r2663Den 2624 16 16 132 318 r2663G164 r2663G165
private theorem r2663S2656N32 : Budget r2663Packed 2663 r2663Den 2656 32 167 := @join r2663Packed 2663 r2663Den 2656 16 16 90 77 r2663G166 r2663G167
private theorem r2663S2688N20 : Budget r2663Packed 2663 r2663Den 2688 20 3 := @join r2663Packed 2663 r2663Den 2688 16 4 3 0 r2663G168 r2663G169
private theorem r2663S2304N64 : Budget r2663Packed 2663 r2663Den 2304 64 4 := @join r2663Packed 2663 r2663Den 2304 32 32 2 2 r2663S2304N32 r2663S2336N32
private theorem r2663S2368N64 : Budget r2663Packed 2663 r2663Den 2368 64 42 := @join r2663Packed 2663 r2663Den 2368 32 32 15 27 r2663S2368N32 r2663S2400N32
private theorem r2663S2432N64 : Budget r2663Packed 2663 r2663Den 2432 64 41 := @join r2663Packed 2663 r2663Den 2432 32 32 26 15 r2663S2432N32 r2663S2464N32
private theorem r2663S2496N64 : Budget r2663Packed 2663 r2663Den 2496 64 50 := @join r2663Packed 2663 r2663Den 2496 32 32 17 33 r2663S2496N32 r2663S2528N32
private theorem r2663S2560N64 : Budget r2663Packed 2663 r2663Den 2560 64 199 := @join r2663Packed 2663 r2663Den 2560 32 32 57 142 r2663S2560N32 r2663S2592N32
private theorem r2663S2624N64 : Budget r2663Packed 2663 r2663Den 2624 64 617 := @join r2663Packed 2663 r2663Den 2624 32 32 450 167 r2663S2624N32 r2663S2656N32
private theorem r2663S2304N128 : Budget r2663Packed 2663 r2663Den 2304 128 46 := @join r2663Packed 2663 r2663Den 2304 64 64 4 42 r2663S2304N64 r2663S2368N64
private theorem r2663S2432N128 : Budget r2663Packed 2663 r2663Den 2432 128 91 := @join r2663Packed 2663 r2663Den 2432 64 64 41 50 r2663S2432N64 r2663S2496N64
private theorem r2663S2560N128 : Budget r2663Packed 2663 r2663Den 2560 128 816 := @join r2663Packed 2663 r2663Den 2560 64 64 199 617 r2663S2560N64 r2663S2624N64
private theorem r2663S2304N256 : Budget r2663Packed 2663 r2663Den 2304 256 137 := @join r2663Packed 2663 r2663Den 2304 128 128 46 91 r2663S2304N128 r2663S2432N128
private theorem r2663S2560N148 : Budget r2663Packed 2663 r2663Den 2560 148 819 := @join r2663Packed 2663 r2663Den 2560 128 20 816 3 r2663S2560N128 r2663S2688N20
private theorem r2663S2304N404 : Budget r2663Packed 2663 r2663Den 2304 404 956 := @join r2663Packed 2663 r2663Den 2304 256 148 137 819 r2663S2304N256 r2663S2560N148
theorem r2663Part3 : Budget r2663Packed 2663 r2663Den 2304 404 956 := r2663S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
