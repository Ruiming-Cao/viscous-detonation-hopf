import Round2uBatch2457Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2457G144 : Budget r2457Packed 2457 r2457Den 2304 16 1 := by decide +kernel
private theorem r2457G145 : Budget r2457Packed 2457 r2457Den 2320 16 1 := by decide +kernel
private theorem r2457G146 : Budget r2457Packed 2457 r2457Den 2336 16 1 := by decide +kernel
private theorem r2457G147 : Budget r2457Packed 2457 r2457Den 2352 16 1 := by decide +kernel
private theorem r2457G148 : Budget r2457Packed 2457 r2457Den 2368 16 5 := by decide +kernel
private theorem r2457G149 : Budget r2457Packed 2457 r2457Den 2384 16 52 := by decide +kernel
private theorem r2457G150 : Budget r2457Packed 2457 r2457Den 2400 16 77 := by decide +kernel
private theorem r2457G151 : Budget r2457Packed 2457 r2457Den 2416 16 99 := by decide +kernel
private theorem r2457G152 : Budget r2457Packed 2457 r2457Den 2432 16 95 := by decide +kernel
private theorem r2457G153 : Budget r2457Packed 2457 r2457Den 2448 16 72 := by decide +kernel
private theorem r2457G154 : Budget r2457Packed 2457 r2457Den 2464 16 54 := by decide +kernel
private theorem r2457G155 : Budget r2457Packed 2457 r2457Den 2480 16 38 := by decide +kernel
private theorem r2457G156 : Budget r2457Packed 2457 r2457Den 2496 16 87 := by decide +kernel
private theorem r2457G157 : Budget r2457Packed 2457 r2457Den 2512 16 95 := by decide +kernel
private theorem r2457G158 : Budget r2457Packed 2457 r2457Den 2528 16 61 := by decide +kernel
private theorem r2457G159 : Budget r2457Packed 2457 r2457Den 2544 16 86 := by decide +kernel
private theorem r2457G160 : Budget r2457Packed 2457 r2457Den 2560 16 114 := by decide +kernel
private theorem r2457G161 : Budget r2457Packed 2457 r2457Den 2576 16 101 := by decide +kernel
private theorem r2457G162 : Budget r2457Packed 2457 r2457Den 2592 16 102 := by decide +kernel
private theorem r2457G163 : Budget r2457Packed 2457 r2457Den 2608 16 213 := by decide +kernel
private theorem r2457G164 : Budget r2457Packed 2457 r2457Den 2624 16 125 := by decide +kernel
private theorem r2457G165 : Budget r2457Packed 2457 r2457Den 2640 16 602 := by decide +kernel
private theorem r2457G166 : Budget r2457Packed 2457 r2457Den 2656 16 454 := by decide +kernel
private theorem r2457G167 : Budget r2457Packed 2457 r2457Den 2672 16 541 := by decide +kernel
private theorem r2457G168 : Budget r2457Packed 2457 r2457Den 2688 16 10 := by decide +kernel
private theorem r2457G169 : Budget r2457Packed 2457 r2457Den 2704 4 0 := by decide +kernel
private theorem r2457S2304N32 : Budget r2457Packed 2457 r2457Den 2304 32 2 := @join r2457Packed 2457 r2457Den 2304 16 16 1 1 r2457G144 r2457G145
private theorem r2457S2336N32 : Budget r2457Packed 2457 r2457Den 2336 32 2 := @join r2457Packed 2457 r2457Den 2336 16 16 1 1 r2457G146 r2457G147
private theorem r2457S2368N32 : Budget r2457Packed 2457 r2457Den 2368 32 57 := @join r2457Packed 2457 r2457Den 2368 16 16 5 52 r2457G148 r2457G149
private theorem r2457S2400N32 : Budget r2457Packed 2457 r2457Den 2400 32 176 := @join r2457Packed 2457 r2457Den 2400 16 16 77 99 r2457G150 r2457G151
private theorem r2457S2432N32 : Budget r2457Packed 2457 r2457Den 2432 32 167 := @join r2457Packed 2457 r2457Den 2432 16 16 95 72 r2457G152 r2457G153
private theorem r2457S2464N32 : Budget r2457Packed 2457 r2457Den 2464 32 92 := @join r2457Packed 2457 r2457Den 2464 16 16 54 38 r2457G154 r2457G155
private theorem r2457S2496N32 : Budget r2457Packed 2457 r2457Den 2496 32 182 := @join r2457Packed 2457 r2457Den 2496 16 16 87 95 r2457G156 r2457G157
private theorem r2457S2528N32 : Budget r2457Packed 2457 r2457Den 2528 32 147 := @join r2457Packed 2457 r2457Den 2528 16 16 61 86 r2457G158 r2457G159
private theorem r2457S2560N32 : Budget r2457Packed 2457 r2457Den 2560 32 215 := @join r2457Packed 2457 r2457Den 2560 16 16 114 101 r2457G160 r2457G161
private theorem r2457S2592N32 : Budget r2457Packed 2457 r2457Den 2592 32 315 := @join r2457Packed 2457 r2457Den 2592 16 16 102 213 r2457G162 r2457G163
private theorem r2457S2624N32 : Budget r2457Packed 2457 r2457Den 2624 32 727 := @join r2457Packed 2457 r2457Den 2624 16 16 125 602 r2457G164 r2457G165
private theorem r2457S2656N32 : Budget r2457Packed 2457 r2457Den 2656 32 995 := @join r2457Packed 2457 r2457Den 2656 16 16 454 541 r2457G166 r2457G167
private theorem r2457S2688N20 : Budget r2457Packed 2457 r2457Den 2688 20 10 := @join r2457Packed 2457 r2457Den 2688 16 4 10 0 r2457G168 r2457G169
private theorem r2457S2304N64 : Budget r2457Packed 2457 r2457Den 2304 64 4 := @join r2457Packed 2457 r2457Den 2304 32 32 2 2 r2457S2304N32 r2457S2336N32
private theorem r2457S2368N64 : Budget r2457Packed 2457 r2457Den 2368 64 233 := @join r2457Packed 2457 r2457Den 2368 32 32 57 176 r2457S2368N32 r2457S2400N32
private theorem r2457S2432N64 : Budget r2457Packed 2457 r2457Den 2432 64 259 := @join r2457Packed 2457 r2457Den 2432 32 32 167 92 r2457S2432N32 r2457S2464N32
private theorem r2457S2496N64 : Budget r2457Packed 2457 r2457Den 2496 64 329 := @join r2457Packed 2457 r2457Den 2496 32 32 182 147 r2457S2496N32 r2457S2528N32
private theorem r2457S2560N64 : Budget r2457Packed 2457 r2457Den 2560 64 530 := @join r2457Packed 2457 r2457Den 2560 32 32 215 315 r2457S2560N32 r2457S2592N32
private theorem r2457S2624N64 : Budget r2457Packed 2457 r2457Den 2624 64 1722 := @join r2457Packed 2457 r2457Den 2624 32 32 727 995 r2457S2624N32 r2457S2656N32
private theorem r2457S2304N128 : Budget r2457Packed 2457 r2457Den 2304 128 237 := @join r2457Packed 2457 r2457Den 2304 64 64 4 233 r2457S2304N64 r2457S2368N64
private theorem r2457S2432N128 : Budget r2457Packed 2457 r2457Den 2432 128 588 := @join r2457Packed 2457 r2457Den 2432 64 64 259 329 r2457S2432N64 r2457S2496N64
private theorem r2457S2560N128 : Budget r2457Packed 2457 r2457Den 2560 128 2252 := @join r2457Packed 2457 r2457Den 2560 64 64 530 1722 r2457S2560N64 r2457S2624N64
private theorem r2457S2304N256 : Budget r2457Packed 2457 r2457Den 2304 256 825 := @join r2457Packed 2457 r2457Den 2304 128 128 237 588 r2457S2304N128 r2457S2432N128
private theorem r2457S2560N148 : Budget r2457Packed 2457 r2457Den 2560 148 2262 := @join r2457Packed 2457 r2457Den 2560 128 20 2252 10 r2457S2560N128 r2457S2688N20
private theorem r2457S2304N404 : Budget r2457Packed 2457 r2457Den 2304 404 3087 := @join r2457Packed 2457 r2457Den 2304 256 148 825 2262 r2457S2304N256 r2457S2560N148
theorem r2457Part3 : Budget r2457Packed 2457 r2457Den 2304 404 3087 := r2457S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
