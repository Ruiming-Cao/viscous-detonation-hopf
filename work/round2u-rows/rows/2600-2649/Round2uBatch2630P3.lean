import Round2uBatch2630Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2630G144 : Budget r2630Packed 2630 r2630Den 2304 16 1 := by decide +kernel
private theorem r2630G145 : Budget r2630Packed 2630 r2630Den 2320 16 1 := by decide +kernel
private theorem r2630G146 : Budget r2630Packed 2630 r2630Den 2336 16 1 := by decide +kernel
private theorem r2630G147 : Budget r2630Packed 2630 r2630Den 2352 16 1 := by decide +kernel
private theorem r2630G148 : Budget r2630Packed 2630 r2630Den 2368 16 2 := by decide +kernel
private theorem r2630G149 : Budget r2630Packed 2630 r2630Den 2384 16 100 := by decide +kernel
private theorem r2630G150 : Budget r2630Packed 2630 r2630Den 2400 16 83 := by decide +kernel
private theorem r2630G151 : Budget r2630Packed 2630 r2630Den 2416 16 80 := by decide +kernel
private theorem r2630G152 : Budget r2630Packed 2630 r2630Den 2432 16 36 := by decide +kernel
private theorem r2630G153 : Budget r2630Packed 2630 r2630Den 2448 16 90 := by decide +kernel
private theorem r2630G154 : Budget r2630Packed 2630 r2630Den 2464 16 21 := by decide +kernel
private theorem r2630G155 : Budget r2630Packed 2630 r2630Den 2480 16 77 := by decide +kernel
private theorem r2630G156 : Budget r2630Packed 2630 r2630Den 2496 16 54 := by decide +kernel
private theorem r2630G157 : Budget r2630Packed 2630 r2630Den 2512 16 101 := by decide +kernel
private theorem r2630G158 : Budget r2630Packed 2630 r2630Den 2528 16 89 := by decide +kernel
private theorem r2630G159 : Budget r2630Packed 2630 r2630Den 2544 16 114 := by decide +kernel
private theorem r2630G160 : Budget r2630Packed 2630 r2630Den 2560 16 119 := by decide +kernel
private theorem r2630G161 : Budget r2630Packed 2630 r2630Den 2576 16 83 := by decide +kernel
private theorem r2630G162 : Budget r2630Packed 2630 r2630Den 2592 16 193 := by decide +kernel
private theorem r2630G163 : Budget r2630Packed 2630 r2630Den 2608 16 106 := by decide +kernel
private theorem r2630G164 : Budget r2630Packed 2630 r2630Den 2624 16 395 := by decide +kernel
private theorem r2630G165 : Budget r2630Packed 2630 r2630Den 2640 16 491 := by decide +kernel
private theorem r2630G166 : Budget r2630Packed 2630 r2630Den 2656 16 550 := by decide +kernel
private theorem r2630G167 : Budget r2630Packed 2630 r2630Den 2672 16 384 := by decide +kernel
private theorem r2630G168 : Budget r2630Packed 2630 r2630Den 2688 16 14 := by decide +kernel
private theorem r2630G169 : Budget r2630Packed 2630 r2630Den 2704 4 0 := by decide +kernel
private theorem r2630S2304N32 : Budget r2630Packed 2630 r2630Den 2304 32 2 := @join r2630Packed 2630 r2630Den 2304 16 16 1 1 r2630G144 r2630G145
private theorem r2630S2336N32 : Budget r2630Packed 2630 r2630Den 2336 32 2 := @join r2630Packed 2630 r2630Den 2336 16 16 1 1 r2630G146 r2630G147
private theorem r2630S2368N32 : Budget r2630Packed 2630 r2630Den 2368 32 102 := @join r2630Packed 2630 r2630Den 2368 16 16 2 100 r2630G148 r2630G149
private theorem r2630S2400N32 : Budget r2630Packed 2630 r2630Den 2400 32 163 := @join r2630Packed 2630 r2630Den 2400 16 16 83 80 r2630G150 r2630G151
private theorem r2630S2432N32 : Budget r2630Packed 2630 r2630Den 2432 32 126 := @join r2630Packed 2630 r2630Den 2432 16 16 36 90 r2630G152 r2630G153
private theorem r2630S2464N32 : Budget r2630Packed 2630 r2630Den 2464 32 98 := @join r2630Packed 2630 r2630Den 2464 16 16 21 77 r2630G154 r2630G155
private theorem r2630S2496N32 : Budget r2630Packed 2630 r2630Den 2496 32 155 := @join r2630Packed 2630 r2630Den 2496 16 16 54 101 r2630G156 r2630G157
private theorem r2630S2528N32 : Budget r2630Packed 2630 r2630Den 2528 32 203 := @join r2630Packed 2630 r2630Den 2528 16 16 89 114 r2630G158 r2630G159
private theorem r2630S2560N32 : Budget r2630Packed 2630 r2630Den 2560 32 202 := @join r2630Packed 2630 r2630Den 2560 16 16 119 83 r2630G160 r2630G161
private theorem r2630S2592N32 : Budget r2630Packed 2630 r2630Den 2592 32 299 := @join r2630Packed 2630 r2630Den 2592 16 16 193 106 r2630G162 r2630G163
private theorem r2630S2624N32 : Budget r2630Packed 2630 r2630Den 2624 32 886 := @join r2630Packed 2630 r2630Den 2624 16 16 395 491 r2630G164 r2630G165
private theorem r2630S2656N32 : Budget r2630Packed 2630 r2630Den 2656 32 934 := @join r2630Packed 2630 r2630Den 2656 16 16 550 384 r2630G166 r2630G167
private theorem r2630S2688N20 : Budget r2630Packed 2630 r2630Den 2688 20 14 := @join r2630Packed 2630 r2630Den 2688 16 4 14 0 r2630G168 r2630G169
private theorem r2630S2304N64 : Budget r2630Packed 2630 r2630Den 2304 64 4 := @join r2630Packed 2630 r2630Den 2304 32 32 2 2 r2630S2304N32 r2630S2336N32
private theorem r2630S2368N64 : Budget r2630Packed 2630 r2630Den 2368 64 265 := @join r2630Packed 2630 r2630Den 2368 32 32 102 163 r2630S2368N32 r2630S2400N32
private theorem r2630S2432N64 : Budget r2630Packed 2630 r2630Den 2432 64 224 := @join r2630Packed 2630 r2630Den 2432 32 32 126 98 r2630S2432N32 r2630S2464N32
private theorem r2630S2496N64 : Budget r2630Packed 2630 r2630Den 2496 64 358 := @join r2630Packed 2630 r2630Den 2496 32 32 155 203 r2630S2496N32 r2630S2528N32
private theorem r2630S2560N64 : Budget r2630Packed 2630 r2630Den 2560 64 501 := @join r2630Packed 2630 r2630Den 2560 32 32 202 299 r2630S2560N32 r2630S2592N32
private theorem r2630S2624N64 : Budget r2630Packed 2630 r2630Den 2624 64 1820 := @join r2630Packed 2630 r2630Den 2624 32 32 886 934 r2630S2624N32 r2630S2656N32
private theorem r2630S2304N128 : Budget r2630Packed 2630 r2630Den 2304 128 269 := @join r2630Packed 2630 r2630Den 2304 64 64 4 265 r2630S2304N64 r2630S2368N64
private theorem r2630S2432N128 : Budget r2630Packed 2630 r2630Den 2432 128 582 := @join r2630Packed 2630 r2630Den 2432 64 64 224 358 r2630S2432N64 r2630S2496N64
private theorem r2630S2560N128 : Budget r2630Packed 2630 r2630Den 2560 128 2321 := @join r2630Packed 2630 r2630Den 2560 64 64 501 1820 r2630S2560N64 r2630S2624N64
private theorem r2630S2304N256 : Budget r2630Packed 2630 r2630Den 2304 256 851 := @join r2630Packed 2630 r2630Den 2304 128 128 269 582 r2630S2304N128 r2630S2432N128
private theorem r2630S2560N148 : Budget r2630Packed 2630 r2630Den 2560 148 2335 := @join r2630Packed 2630 r2630Den 2560 128 20 2321 14 r2630S2560N128 r2630S2688N20
private theorem r2630S2304N404 : Budget r2630Packed 2630 r2630Den 2304 404 3186 := @join r2630Packed 2630 r2630Den 2304 256 148 851 2335 r2630S2304N256 r2630S2560N148
theorem r2630Part3 : Budget r2630Packed 2630 r2630Den 2304 404 3186 := r2630S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
