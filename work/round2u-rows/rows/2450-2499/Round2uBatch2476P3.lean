import Round2uBatch2476Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2476G144 : Budget r2476Packed 2476 r2476Den 2304 16 1 := by decide +kernel
private theorem r2476G145 : Budget r2476Packed 2476 r2476Den 2320 16 1 := by decide +kernel
private theorem r2476G146 : Budget r2476Packed 2476 r2476Den 2336 16 1 := by decide +kernel
private theorem r2476G147 : Budget r2476Packed 2476 r2476Den 2352 16 1 := by decide +kernel
private theorem r2476G148 : Budget r2476Packed 2476 r2476Den 2368 16 2 := by decide +kernel
private theorem r2476G149 : Budget r2476Packed 2476 r2476Den 2384 16 45 := by decide +kernel
private theorem r2476G150 : Budget r2476Packed 2476 r2476Den 2400 16 29 := by decide +kernel
private theorem r2476G151 : Budget r2476Packed 2476 r2476Den 2416 16 35 := by decide +kernel
private theorem r2476G152 : Budget r2476Packed 2476 r2476Den 2432 16 38 := by decide +kernel
private theorem r2476G153 : Budget r2476Packed 2476 r2476Den 2448 16 16 := by decide +kernel
private theorem r2476G154 : Budget r2476Packed 2476 r2476Den 2464 16 17 := by decide +kernel
private theorem r2476G155 : Budget r2476Packed 2476 r2476Den 2480 16 19 := by decide +kernel
private theorem r2476G156 : Budget r2476Packed 2476 r2476Den 2496 16 24 := by decide +kernel
private theorem r2476G157 : Budget r2476Packed 2476 r2476Den 2512 16 25 := by decide +kernel
private theorem r2476G158 : Budget r2476Packed 2476 r2476Den 2528 16 17 := by decide +kernel
private theorem r2476G159 : Budget r2476Packed 2476 r2476Den 2544 16 25 := by decide +kernel
private theorem r2476G160 : Budget r2476Packed 2476 r2476Den 2560 16 37 := by decide +kernel
private theorem r2476G161 : Budget r2476Packed 2476 r2476Den 2576 16 57 := by decide +kernel
private theorem r2476G162 : Budget r2476Packed 2476 r2476Den 2592 16 32 := by decide +kernel
private theorem r2476G163 : Budget r2476Packed 2476 r2476Den 2608 16 72 := by decide +kernel
private theorem r2476G164 : Budget r2476Packed 2476 r2476Den 2624 16 116 := by decide +kernel
private theorem r2476G165 : Budget r2476Packed 2476 r2476Den 2640 16 142 := by decide +kernel
private theorem r2476G166 : Budget r2476Packed 2476 r2476Den 2656 16 275 := by decide +kernel
private theorem r2476G167 : Budget r2476Packed 2476 r2476Den 2672 16 199 := by decide +kernel
private theorem r2476G168 : Budget r2476Packed 2476 r2476Den 2688 16 4 := by decide +kernel
private theorem r2476G169 : Budget r2476Packed 2476 r2476Den 2704 4 0 := by decide +kernel
private theorem r2476S2304N32 : Budget r2476Packed 2476 r2476Den 2304 32 2 := @join r2476Packed 2476 r2476Den 2304 16 16 1 1 r2476G144 r2476G145
private theorem r2476S2336N32 : Budget r2476Packed 2476 r2476Den 2336 32 2 := @join r2476Packed 2476 r2476Den 2336 16 16 1 1 r2476G146 r2476G147
private theorem r2476S2368N32 : Budget r2476Packed 2476 r2476Den 2368 32 47 := @join r2476Packed 2476 r2476Den 2368 16 16 2 45 r2476G148 r2476G149
private theorem r2476S2400N32 : Budget r2476Packed 2476 r2476Den 2400 32 64 := @join r2476Packed 2476 r2476Den 2400 16 16 29 35 r2476G150 r2476G151
private theorem r2476S2432N32 : Budget r2476Packed 2476 r2476Den 2432 32 54 := @join r2476Packed 2476 r2476Den 2432 16 16 38 16 r2476G152 r2476G153
private theorem r2476S2464N32 : Budget r2476Packed 2476 r2476Den 2464 32 36 := @join r2476Packed 2476 r2476Den 2464 16 16 17 19 r2476G154 r2476G155
private theorem r2476S2496N32 : Budget r2476Packed 2476 r2476Den 2496 32 49 := @join r2476Packed 2476 r2476Den 2496 16 16 24 25 r2476G156 r2476G157
private theorem r2476S2528N32 : Budget r2476Packed 2476 r2476Den 2528 32 42 := @join r2476Packed 2476 r2476Den 2528 16 16 17 25 r2476G158 r2476G159
private theorem r2476S2560N32 : Budget r2476Packed 2476 r2476Den 2560 32 94 := @join r2476Packed 2476 r2476Den 2560 16 16 37 57 r2476G160 r2476G161
private theorem r2476S2592N32 : Budget r2476Packed 2476 r2476Den 2592 32 104 := @join r2476Packed 2476 r2476Den 2592 16 16 32 72 r2476G162 r2476G163
private theorem r2476S2624N32 : Budget r2476Packed 2476 r2476Den 2624 32 258 := @join r2476Packed 2476 r2476Den 2624 16 16 116 142 r2476G164 r2476G165
private theorem r2476S2656N32 : Budget r2476Packed 2476 r2476Den 2656 32 474 := @join r2476Packed 2476 r2476Den 2656 16 16 275 199 r2476G166 r2476G167
private theorem r2476S2688N20 : Budget r2476Packed 2476 r2476Den 2688 20 4 := @join r2476Packed 2476 r2476Den 2688 16 4 4 0 r2476G168 r2476G169
private theorem r2476S2304N64 : Budget r2476Packed 2476 r2476Den 2304 64 4 := @join r2476Packed 2476 r2476Den 2304 32 32 2 2 r2476S2304N32 r2476S2336N32
private theorem r2476S2368N64 : Budget r2476Packed 2476 r2476Den 2368 64 111 := @join r2476Packed 2476 r2476Den 2368 32 32 47 64 r2476S2368N32 r2476S2400N32
private theorem r2476S2432N64 : Budget r2476Packed 2476 r2476Den 2432 64 90 := @join r2476Packed 2476 r2476Den 2432 32 32 54 36 r2476S2432N32 r2476S2464N32
private theorem r2476S2496N64 : Budget r2476Packed 2476 r2476Den 2496 64 91 := @join r2476Packed 2476 r2476Den 2496 32 32 49 42 r2476S2496N32 r2476S2528N32
private theorem r2476S2560N64 : Budget r2476Packed 2476 r2476Den 2560 64 198 := @join r2476Packed 2476 r2476Den 2560 32 32 94 104 r2476S2560N32 r2476S2592N32
private theorem r2476S2624N64 : Budget r2476Packed 2476 r2476Den 2624 64 732 := @join r2476Packed 2476 r2476Den 2624 32 32 258 474 r2476S2624N32 r2476S2656N32
private theorem r2476S2304N128 : Budget r2476Packed 2476 r2476Den 2304 128 115 := @join r2476Packed 2476 r2476Den 2304 64 64 4 111 r2476S2304N64 r2476S2368N64
private theorem r2476S2432N128 : Budget r2476Packed 2476 r2476Den 2432 128 181 := @join r2476Packed 2476 r2476Den 2432 64 64 90 91 r2476S2432N64 r2476S2496N64
private theorem r2476S2560N128 : Budget r2476Packed 2476 r2476Den 2560 128 930 := @join r2476Packed 2476 r2476Den 2560 64 64 198 732 r2476S2560N64 r2476S2624N64
private theorem r2476S2304N256 : Budget r2476Packed 2476 r2476Den 2304 256 296 := @join r2476Packed 2476 r2476Den 2304 128 128 115 181 r2476S2304N128 r2476S2432N128
private theorem r2476S2560N148 : Budget r2476Packed 2476 r2476Den 2560 148 934 := @join r2476Packed 2476 r2476Den 2560 128 20 930 4 r2476S2560N128 r2476S2688N20
private theorem r2476S2304N404 : Budget r2476Packed 2476 r2476Den 2304 404 1230 := @join r2476Packed 2476 r2476Den 2304 256 148 296 934 r2476S2304N256 r2476S2560N148
theorem r2476Part3 : Budget r2476Packed 2476 r2476Den 2304 404 1230 := r2476S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
