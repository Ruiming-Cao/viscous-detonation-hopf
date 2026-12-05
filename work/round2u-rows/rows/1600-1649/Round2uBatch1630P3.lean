import Round2uBatch1630Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1630G144 : Budget r1630Packed 1630 r1630Den 2304 16 1 := by decide +kernel
private theorem r1630G145 : Budget r1630Packed 1630 r1630Den 2320 16 1 := by decide +kernel
private theorem r1630G146 : Budget r1630Packed 1630 r1630Den 2336 16 1 := by decide +kernel
private theorem r1630G147 : Budget r1630Packed 1630 r1630Den 2352 16 1 := by decide +kernel
private theorem r1630G148 : Budget r1630Packed 1630 r1630Den 2368 16 1 := by decide +kernel
private theorem r1630G149 : Budget r1630Packed 1630 r1630Den 2384 16 1 := by decide +kernel
private theorem r1630G150 : Budget r1630Packed 1630 r1630Den 2400 16 1 := by decide +kernel
private theorem r1630G151 : Budget r1630Packed 1630 r1630Den 2416 16 1 := by decide +kernel
private theorem r1630G152 : Budget r1630Packed 1630 r1630Den 2432 16 1 := by decide +kernel
private theorem r1630G153 : Budget r1630Packed 1630 r1630Den 2448 16 1 := by decide +kernel
private theorem r1630G154 : Budget r1630Packed 1630 r1630Den 2464 16 1 := by decide +kernel
private theorem r1630G155 : Budget r1630Packed 1630 r1630Den 2480 16 1 := by decide +kernel
private theorem r1630G156 : Budget r1630Packed 1630 r1630Den 2496 16 1 := by decide +kernel
private theorem r1630G157 : Budget r1630Packed 1630 r1630Den 2512 16 1 := by decide +kernel
private theorem r1630G158 : Budget r1630Packed 1630 r1630Den 2528 16 1 := by decide +kernel
private theorem r1630G159 : Budget r1630Packed 1630 r1630Den 2544 16 1 := by decide +kernel
private theorem r1630G160 : Budget r1630Packed 1630 r1630Den 2560 16 1 := by decide +kernel
private theorem r1630G161 : Budget r1630Packed 1630 r1630Den 2576 16 1 := by decide +kernel
private theorem r1630G162 : Budget r1630Packed 1630 r1630Den 2592 16 1 := by decide +kernel
private theorem r1630G163 : Budget r1630Packed 1630 r1630Den 2608 16 1 := by decide +kernel
private theorem r1630G164 : Budget r1630Packed 1630 r1630Den 2624 16 1 := by decide +kernel
private theorem r1630G165 : Budget r1630Packed 1630 r1630Den 2640 16 1 := by decide +kernel
private theorem r1630G166 : Budget r1630Packed 1630 r1630Den 2656 16 1 := by decide +kernel
private theorem r1630G167 : Budget r1630Packed 1630 r1630Den 2672 16 1 := by decide +kernel
private theorem r1630G168 : Budget r1630Packed 1630 r1630Den 2688 16 1 := by decide +kernel
private theorem r1630G169 : Budget r1630Packed 1630 r1630Den 2704 4 0 := by decide +kernel
private theorem r1630S2304N32 : Budget r1630Packed 1630 r1630Den 2304 32 2 := @join r1630Packed 1630 r1630Den 2304 16 16 1 1 r1630G144 r1630G145
private theorem r1630S2336N32 : Budget r1630Packed 1630 r1630Den 2336 32 2 := @join r1630Packed 1630 r1630Den 2336 16 16 1 1 r1630G146 r1630G147
private theorem r1630S2368N32 : Budget r1630Packed 1630 r1630Den 2368 32 2 := @join r1630Packed 1630 r1630Den 2368 16 16 1 1 r1630G148 r1630G149
private theorem r1630S2400N32 : Budget r1630Packed 1630 r1630Den 2400 32 2 := @join r1630Packed 1630 r1630Den 2400 16 16 1 1 r1630G150 r1630G151
private theorem r1630S2432N32 : Budget r1630Packed 1630 r1630Den 2432 32 2 := @join r1630Packed 1630 r1630Den 2432 16 16 1 1 r1630G152 r1630G153
private theorem r1630S2464N32 : Budget r1630Packed 1630 r1630Den 2464 32 2 := @join r1630Packed 1630 r1630Den 2464 16 16 1 1 r1630G154 r1630G155
private theorem r1630S2496N32 : Budget r1630Packed 1630 r1630Den 2496 32 2 := @join r1630Packed 1630 r1630Den 2496 16 16 1 1 r1630G156 r1630G157
private theorem r1630S2528N32 : Budget r1630Packed 1630 r1630Den 2528 32 2 := @join r1630Packed 1630 r1630Den 2528 16 16 1 1 r1630G158 r1630G159
private theorem r1630S2560N32 : Budget r1630Packed 1630 r1630Den 2560 32 2 := @join r1630Packed 1630 r1630Den 2560 16 16 1 1 r1630G160 r1630G161
private theorem r1630S2592N32 : Budget r1630Packed 1630 r1630Den 2592 32 2 := @join r1630Packed 1630 r1630Den 2592 16 16 1 1 r1630G162 r1630G163
private theorem r1630S2624N32 : Budget r1630Packed 1630 r1630Den 2624 32 2 := @join r1630Packed 1630 r1630Den 2624 16 16 1 1 r1630G164 r1630G165
private theorem r1630S2656N32 : Budget r1630Packed 1630 r1630Den 2656 32 2 := @join r1630Packed 1630 r1630Den 2656 16 16 1 1 r1630G166 r1630G167
private theorem r1630S2688N20 : Budget r1630Packed 1630 r1630Den 2688 20 1 := @join r1630Packed 1630 r1630Den 2688 16 4 1 0 r1630G168 r1630G169
private theorem r1630S2304N64 : Budget r1630Packed 1630 r1630Den 2304 64 4 := @join r1630Packed 1630 r1630Den 2304 32 32 2 2 r1630S2304N32 r1630S2336N32
private theorem r1630S2368N64 : Budget r1630Packed 1630 r1630Den 2368 64 4 := @join r1630Packed 1630 r1630Den 2368 32 32 2 2 r1630S2368N32 r1630S2400N32
private theorem r1630S2432N64 : Budget r1630Packed 1630 r1630Den 2432 64 4 := @join r1630Packed 1630 r1630Den 2432 32 32 2 2 r1630S2432N32 r1630S2464N32
private theorem r1630S2496N64 : Budget r1630Packed 1630 r1630Den 2496 64 4 := @join r1630Packed 1630 r1630Den 2496 32 32 2 2 r1630S2496N32 r1630S2528N32
private theorem r1630S2560N64 : Budget r1630Packed 1630 r1630Den 2560 64 4 := @join r1630Packed 1630 r1630Den 2560 32 32 2 2 r1630S2560N32 r1630S2592N32
private theorem r1630S2624N64 : Budget r1630Packed 1630 r1630Den 2624 64 4 := @join r1630Packed 1630 r1630Den 2624 32 32 2 2 r1630S2624N32 r1630S2656N32
private theorem r1630S2304N128 : Budget r1630Packed 1630 r1630Den 2304 128 8 := @join r1630Packed 1630 r1630Den 2304 64 64 4 4 r1630S2304N64 r1630S2368N64
private theorem r1630S2432N128 : Budget r1630Packed 1630 r1630Den 2432 128 8 := @join r1630Packed 1630 r1630Den 2432 64 64 4 4 r1630S2432N64 r1630S2496N64
private theorem r1630S2560N128 : Budget r1630Packed 1630 r1630Den 2560 128 8 := @join r1630Packed 1630 r1630Den 2560 64 64 4 4 r1630S2560N64 r1630S2624N64
private theorem r1630S2304N256 : Budget r1630Packed 1630 r1630Den 2304 256 16 := @join r1630Packed 1630 r1630Den 2304 128 128 8 8 r1630S2304N128 r1630S2432N128
private theorem r1630S2560N148 : Budget r1630Packed 1630 r1630Den 2560 148 9 := @join r1630Packed 1630 r1630Den 2560 128 20 8 1 r1630S2560N128 r1630S2688N20
private theorem r1630S2304N404 : Budget r1630Packed 1630 r1630Den 2304 404 25 := @join r1630Packed 1630 r1630Den 2304 256 148 16 9 r1630S2304N256 r1630S2560N148
theorem r1630Part3 : Budget r1630Packed 1630 r1630Den 2304 404 25 := r1630S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
