import Round2uBatch2450Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2450G144 : Budget r2450Packed 2450 r2450Den 2304 16 1 := by decide +kernel
private theorem r2450G145 : Budget r2450Packed 2450 r2450Den 2320 16 1 := by decide +kernel
private theorem r2450G146 : Budget r2450Packed 2450 r2450Den 2336 16 1 := by decide +kernel
private theorem r2450G147 : Budget r2450Packed 2450 r2450Den 2352 16 1 := by decide +kernel
private theorem r2450G148 : Budget r2450Packed 2450 r2450Den 2368 16 4 := by decide +kernel
private theorem r2450G149 : Budget r2450Packed 2450 r2450Den 2384 16 180 := by decide +kernel
private theorem r2450G150 : Budget r2450Packed 2450 r2450Den 2400 16 91 := by decide +kernel
private theorem r2450G151 : Budget r2450Packed 2450 r2450Den 2416 16 109 := by decide +kernel
private theorem r2450G152 : Budget r2450Packed 2450 r2450Den 2432 16 135 := by decide +kernel
private theorem r2450G153 : Budget r2450Packed 2450 r2450Den 2448 16 85 := by decide +kernel
private theorem r2450G154 : Budget r2450Packed 2450 r2450Den 2464 16 64 := by decide +kernel
private theorem r2450G155 : Budget r2450Packed 2450 r2450Den 2480 16 46 := by decide +kernel
private theorem r2450G156 : Budget r2450Packed 2450 r2450Den 2496 16 93 := by decide +kernel
private theorem r2450G157 : Budget r2450Packed 2450 r2450Den 2512 16 79 := by decide +kernel
private theorem r2450G158 : Budget r2450Packed 2450 r2450Den 2528 16 92 := by decide +kernel
private theorem r2450G159 : Budget r2450Packed 2450 r2450Den 2544 16 172 := by decide +kernel
private theorem r2450G160 : Budget r2450Packed 2450 r2450Den 2560 16 239 := by decide +kernel
private theorem r2450G161 : Budget r2450Packed 2450 r2450Den 2576 16 146 := by decide +kernel
private theorem r2450G162 : Budget r2450Packed 2450 r2450Den 2592 16 238 := by decide +kernel
private theorem r2450G163 : Budget r2450Packed 2450 r2450Den 2608 16 305 := by decide +kernel
private theorem r2450G164 : Budget r2450Packed 2450 r2450Den 2624 16 337 := by decide +kernel
private theorem r2450G165 : Budget r2450Packed 2450 r2450Den 2640 16 580 := by decide +kernel
private theorem r2450G166 : Budget r2450Packed 2450 r2450Den 2656 16 399 := by decide +kernel
private theorem r2450G167 : Budget r2450Packed 2450 r2450Den 2672 16 478 := by decide +kernel
private theorem r2450G168 : Budget r2450Packed 2450 r2450Den 2688 16 12 := by decide +kernel
private theorem r2450G169 : Budget r2450Packed 2450 r2450Den 2704 4 0 := by decide +kernel
private theorem r2450S2304N32 : Budget r2450Packed 2450 r2450Den 2304 32 2 := @join r2450Packed 2450 r2450Den 2304 16 16 1 1 r2450G144 r2450G145
private theorem r2450S2336N32 : Budget r2450Packed 2450 r2450Den 2336 32 2 := @join r2450Packed 2450 r2450Den 2336 16 16 1 1 r2450G146 r2450G147
private theorem r2450S2368N32 : Budget r2450Packed 2450 r2450Den 2368 32 184 := @join r2450Packed 2450 r2450Den 2368 16 16 4 180 r2450G148 r2450G149
private theorem r2450S2400N32 : Budget r2450Packed 2450 r2450Den 2400 32 200 := @join r2450Packed 2450 r2450Den 2400 16 16 91 109 r2450G150 r2450G151
private theorem r2450S2432N32 : Budget r2450Packed 2450 r2450Den 2432 32 220 := @join r2450Packed 2450 r2450Den 2432 16 16 135 85 r2450G152 r2450G153
private theorem r2450S2464N32 : Budget r2450Packed 2450 r2450Den 2464 32 110 := @join r2450Packed 2450 r2450Den 2464 16 16 64 46 r2450G154 r2450G155
private theorem r2450S2496N32 : Budget r2450Packed 2450 r2450Den 2496 32 172 := @join r2450Packed 2450 r2450Den 2496 16 16 93 79 r2450G156 r2450G157
private theorem r2450S2528N32 : Budget r2450Packed 2450 r2450Den 2528 32 264 := @join r2450Packed 2450 r2450Den 2528 16 16 92 172 r2450G158 r2450G159
private theorem r2450S2560N32 : Budget r2450Packed 2450 r2450Den 2560 32 385 := @join r2450Packed 2450 r2450Den 2560 16 16 239 146 r2450G160 r2450G161
private theorem r2450S2592N32 : Budget r2450Packed 2450 r2450Den 2592 32 543 := @join r2450Packed 2450 r2450Den 2592 16 16 238 305 r2450G162 r2450G163
private theorem r2450S2624N32 : Budget r2450Packed 2450 r2450Den 2624 32 917 := @join r2450Packed 2450 r2450Den 2624 16 16 337 580 r2450G164 r2450G165
private theorem r2450S2656N32 : Budget r2450Packed 2450 r2450Den 2656 32 877 := @join r2450Packed 2450 r2450Den 2656 16 16 399 478 r2450G166 r2450G167
private theorem r2450S2688N20 : Budget r2450Packed 2450 r2450Den 2688 20 12 := @join r2450Packed 2450 r2450Den 2688 16 4 12 0 r2450G168 r2450G169
private theorem r2450S2304N64 : Budget r2450Packed 2450 r2450Den 2304 64 4 := @join r2450Packed 2450 r2450Den 2304 32 32 2 2 r2450S2304N32 r2450S2336N32
private theorem r2450S2368N64 : Budget r2450Packed 2450 r2450Den 2368 64 384 := @join r2450Packed 2450 r2450Den 2368 32 32 184 200 r2450S2368N32 r2450S2400N32
private theorem r2450S2432N64 : Budget r2450Packed 2450 r2450Den 2432 64 330 := @join r2450Packed 2450 r2450Den 2432 32 32 220 110 r2450S2432N32 r2450S2464N32
private theorem r2450S2496N64 : Budget r2450Packed 2450 r2450Den 2496 64 436 := @join r2450Packed 2450 r2450Den 2496 32 32 172 264 r2450S2496N32 r2450S2528N32
private theorem r2450S2560N64 : Budget r2450Packed 2450 r2450Den 2560 64 928 := @join r2450Packed 2450 r2450Den 2560 32 32 385 543 r2450S2560N32 r2450S2592N32
private theorem r2450S2624N64 : Budget r2450Packed 2450 r2450Den 2624 64 1794 := @join r2450Packed 2450 r2450Den 2624 32 32 917 877 r2450S2624N32 r2450S2656N32
private theorem r2450S2304N128 : Budget r2450Packed 2450 r2450Den 2304 128 388 := @join r2450Packed 2450 r2450Den 2304 64 64 4 384 r2450S2304N64 r2450S2368N64
private theorem r2450S2432N128 : Budget r2450Packed 2450 r2450Den 2432 128 766 := @join r2450Packed 2450 r2450Den 2432 64 64 330 436 r2450S2432N64 r2450S2496N64
private theorem r2450S2560N128 : Budget r2450Packed 2450 r2450Den 2560 128 2722 := @join r2450Packed 2450 r2450Den 2560 64 64 928 1794 r2450S2560N64 r2450S2624N64
private theorem r2450S2304N256 : Budget r2450Packed 2450 r2450Den 2304 256 1154 := @join r2450Packed 2450 r2450Den 2304 128 128 388 766 r2450S2304N128 r2450S2432N128
private theorem r2450S2560N148 : Budget r2450Packed 2450 r2450Den 2560 148 2734 := @join r2450Packed 2450 r2450Den 2560 128 20 2722 12 r2450S2560N128 r2450S2688N20
private theorem r2450S2304N404 : Budget r2450Packed 2450 r2450Den 2304 404 3888 := @join r2450Packed 2450 r2450Den 2304 256 148 1154 2734 r2450S2304N256 r2450S2560N148
theorem r2450Part3 : Budget r2450Packed 2450 r2450Den 2304 404 3888 := r2450S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
