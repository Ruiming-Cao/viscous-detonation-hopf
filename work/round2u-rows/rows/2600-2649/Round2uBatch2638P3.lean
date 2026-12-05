import Round2uBatch2638Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2638G144 : Budget r2638Packed 2638 r2638Den 2304 16 1 := by decide +kernel
private theorem r2638G145 : Budget r2638Packed 2638 r2638Den 2320 16 1 := by decide +kernel
private theorem r2638G146 : Budget r2638Packed 2638 r2638Den 2336 16 1 := by decide +kernel
private theorem r2638G147 : Budget r2638Packed 2638 r2638Den 2352 16 1 := by decide +kernel
private theorem r2638G148 : Budget r2638Packed 2638 r2638Den 2368 16 4 := by decide +kernel
private theorem r2638G149 : Budget r2638Packed 2638 r2638Den 2384 16 87 := by decide +kernel
private theorem r2638G150 : Budget r2638Packed 2638 r2638Den 2400 16 57 := by decide +kernel
private theorem r2638G151 : Budget r2638Packed 2638 r2638Den 2416 16 76 := by decide +kernel
private theorem r2638G152 : Budget r2638Packed 2638 r2638Den 2432 16 50 := by decide +kernel
private theorem r2638G153 : Budget r2638Packed 2638 r2638Den 2448 16 54 := by decide +kernel
private theorem r2638G154 : Budget r2638Packed 2638 r2638Den 2464 16 48 := by decide +kernel
private theorem r2638G155 : Budget r2638Packed 2638 r2638Den 2480 16 37 := by decide +kernel
private theorem r2638G156 : Budget r2638Packed 2638 r2638Den 2496 16 90 := by decide +kernel
private theorem r2638G157 : Budget r2638Packed 2638 r2638Den 2512 16 69 := by decide +kernel
private theorem r2638G158 : Budget r2638Packed 2638 r2638Den 2528 16 77 := by decide +kernel
private theorem r2638G159 : Budget r2638Packed 2638 r2638Den 2544 16 125 := by decide +kernel
private theorem r2638G160 : Budget r2638Packed 2638 r2638Den 2560 16 91 := by decide +kernel
private theorem r2638G161 : Budget r2638Packed 2638 r2638Den 2576 16 133 := by decide +kernel
private theorem r2638G162 : Budget r2638Packed 2638 r2638Den 2592 16 232 := by decide +kernel
private theorem r2638G163 : Budget r2638Packed 2638 r2638Den 2608 16 251 := by decide +kernel
private theorem r2638G164 : Budget r2638Packed 2638 r2638Den 2624 16 467 := by decide +kernel
private theorem r2638G165 : Budget r2638Packed 2638 r2638Den 2640 16 419 := by decide +kernel
private theorem r2638G166 : Budget r2638Packed 2638 r2638Den 2656 16 596 := by decide +kernel
private theorem r2638G167 : Budget r2638Packed 2638 r2638Den 2672 16 592 := by decide +kernel
private theorem r2638G168 : Budget r2638Packed 2638 r2638Den 2688 16 12 := by decide +kernel
private theorem r2638G169 : Budget r2638Packed 2638 r2638Den 2704 4 0 := by decide +kernel
private theorem r2638S2304N32 : Budget r2638Packed 2638 r2638Den 2304 32 2 := @join r2638Packed 2638 r2638Den 2304 16 16 1 1 r2638G144 r2638G145
private theorem r2638S2336N32 : Budget r2638Packed 2638 r2638Den 2336 32 2 := @join r2638Packed 2638 r2638Den 2336 16 16 1 1 r2638G146 r2638G147
private theorem r2638S2368N32 : Budget r2638Packed 2638 r2638Den 2368 32 91 := @join r2638Packed 2638 r2638Den 2368 16 16 4 87 r2638G148 r2638G149
private theorem r2638S2400N32 : Budget r2638Packed 2638 r2638Den 2400 32 133 := @join r2638Packed 2638 r2638Den 2400 16 16 57 76 r2638G150 r2638G151
private theorem r2638S2432N32 : Budget r2638Packed 2638 r2638Den 2432 32 104 := @join r2638Packed 2638 r2638Den 2432 16 16 50 54 r2638G152 r2638G153
private theorem r2638S2464N32 : Budget r2638Packed 2638 r2638Den 2464 32 85 := @join r2638Packed 2638 r2638Den 2464 16 16 48 37 r2638G154 r2638G155
private theorem r2638S2496N32 : Budget r2638Packed 2638 r2638Den 2496 32 159 := @join r2638Packed 2638 r2638Den 2496 16 16 90 69 r2638G156 r2638G157
private theorem r2638S2528N32 : Budget r2638Packed 2638 r2638Den 2528 32 202 := @join r2638Packed 2638 r2638Den 2528 16 16 77 125 r2638G158 r2638G159
private theorem r2638S2560N32 : Budget r2638Packed 2638 r2638Den 2560 32 224 := @join r2638Packed 2638 r2638Den 2560 16 16 91 133 r2638G160 r2638G161
private theorem r2638S2592N32 : Budget r2638Packed 2638 r2638Den 2592 32 483 := @join r2638Packed 2638 r2638Den 2592 16 16 232 251 r2638G162 r2638G163
private theorem r2638S2624N32 : Budget r2638Packed 2638 r2638Den 2624 32 886 := @join r2638Packed 2638 r2638Den 2624 16 16 467 419 r2638G164 r2638G165
private theorem r2638S2656N32 : Budget r2638Packed 2638 r2638Den 2656 32 1188 := @join r2638Packed 2638 r2638Den 2656 16 16 596 592 r2638G166 r2638G167
private theorem r2638S2688N20 : Budget r2638Packed 2638 r2638Den 2688 20 12 := @join r2638Packed 2638 r2638Den 2688 16 4 12 0 r2638G168 r2638G169
private theorem r2638S2304N64 : Budget r2638Packed 2638 r2638Den 2304 64 4 := @join r2638Packed 2638 r2638Den 2304 32 32 2 2 r2638S2304N32 r2638S2336N32
private theorem r2638S2368N64 : Budget r2638Packed 2638 r2638Den 2368 64 224 := @join r2638Packed 2638 r2638Den 2368 32 32 91 133 r2638S2368N32 r2638S2400N32
private theorem r2638S2432N64 : Budget r2638Packed 2638 r2638Den 2432 64 189 := @join r2638Packed 2638 r2638Den 2432 32 32 104 85 r2638S2432N32 r2638S2464N32
private theorem r2638S2496N64 : Budget r2638Packed 2638 r2638Den 2496 64 361 := @join r2638Packed 2638 r2638Den 2496 32 32 159 202 r2638S2496N32 r2638S2528N32
private theorem r2638S2560N64 : Budget r2638Packed 2638 r2638Den 2560 64 707 := @join r2638Packed 2638 r2638Den 2560 32 32 224 483 r2638S2560N32 r2638S2592N32
private theorem r2638S2624N64 : Budget r2638Packed 2638 r2638Den 2624 64 2074 := @join r2638Packed 2638 r2638Den 2624 32 32 886 1188 r2638S2624N32 r2638S2656N32
private theorem r2638S2304N128 : Budget r2638Packed 2638 r2638Den 2304 128 228 := @join r2638Packed 2638 r2638Den 2304 64 64 4 224 r2638S2304N64 r2638S2368N64
private theorem r2638S2432N128 : Budget r2638Packed 2638 r2638Den 2432 128 550 := @join r2638Packed 2638 r2638Den 2432 64 64 189 361 r2638S2432N64 r2638S2496N64
private theorem r2638S2560N128 : Budget r2638Packed 2638 r2638Den 2560 128 2781 := @join r2638Packed 2638 r2638Den 2560 64 64 707 2074 r2638S2560N64 r2638S2624N64
private theorem r2638S2304N256 : Budget r2638Packed 2638 r2638Den 2304 256 778 := @join r2638Packed 2638 r2638Den 2304 128 128 228 550 r2638S2304N128 r2638S2432N128
private theorem r2638S2560N148 : Budget r2638Packed 2638 r2638Den 2560 148 2793 := @join r2638Packed 2638 r2638Den 2560 128 20 2781 12 r2638S2560N128 r2638S2688N20
private theorem r2638S2304N404 : Budget r2638Packed 2638 r2638Den 2304 404 3571 := @join r2638Packed 2638 r2638Den 2304 256 148 778 2793 r2638S2304N256 r2638S2560N148
theorem r2638Part3 : Budget r2638Packed 2638 r2638Den 2304 404 3571 := r2638S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
