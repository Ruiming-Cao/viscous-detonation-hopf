import Round2uBatch2500Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2500G144 : Budget r2500Packed 2500 r2500Den 2304 16 1 := by decide +kernel
private theorem r2500G145 : Budget r2500Packed 2500 r2500Den 2320 16 1 := by decide +kernel
private theorem r2500G146 : Budget r2500Packed 2500 r2500Den 2336 16 1 := by decide +kernel
private theorem r2500G147 : Budget r2500Packed 2500 r2500Den 2352 16 1 := by decide +kernel
private theorem r2500G148 : Budget r2500Packed 2500 r2500Den 2368 16 1 := by decide +kernel
private theorem r2500G149 : Budget r2500Packed 2500 r2500Den 2384 16 37 := by decide +kernel
private theorem r2500G150 : Budget r2500Packed 2500 r2500Den 2400 16 30 := by decide +kernel
private theorem r2500G151 : Budget r2500Packed 2500 r2500Den 2416 16 24 := by decide +kernel
private theorem r2500G152 : Budget r2500Packed 2500 r2500Den 2432 16 16 := by decide +kernel
private theorem r2500G153 : Budget r2500Packed 2500 r2500Den 2448 16 22 := by decide +kernel
private theorem r2500G154 : Budget r2500Packed 2500 r2500Den 2464 16 20 := by decide +kernel
private theorem r2500G155 : Budget r2500Packed 2500 r2500Den 2480 16 17 := by decide +kernel
private theorem r2500G156 : Budget r2500Packed 2500 r2500Den 2496 16 24 := by decide +kernel
private theorem r2500G157 : Budget r2500Packed 2500 r2500Den 2512 16 29 := by decide +kernel
private theorem r2500G158 : Budget r2500Packed 2500 r2500Den 2528 16 15 := by decide +kernel
private theorem r2500G159 : Budget r2500Packed 2500 r2500Den 2544 16 18 := by decide +kernel
private theorem r2500G160 : Budget r2500Packed 2500 r2500Den 2560 16 33 := by decide +kernel
private theorem r2500G161 : Budget r2500Packed 2500 r2500Den 2576 16 53 := by decide +kernel
private theorem r2500G162 : Budget r2500Packed 2500 r2500Den 2592 16 108 := by decide +kernel
private theorem r2500G163 : Budget r2500Packed 2500 r2500Den 2608 16 82 := by decide +kernel
private theorem r2500G164 : Budget r2500Packed 2500 r2500Den 2624 16 65 := by decide +kernel
private theorem r2500G165 : Budget r2500Packed 2500 r2500Den 2640 16 131 := by decide +kernel
private theorem r2500G166 : Budget r2500Packed 2500 r2500Den 2656 16 90 := by decide +kernel
private theorem r2500G167 : Budget r2500Packed 2500 r2500Den 2672 16 155 := by decide +kernel
private theorem r2500G168 : Budget r2500Packed 2500 r2500Den 2688 16 5 := by decide +kernel
private theorem r2500G169 : Budget r2500Packed 2500 r2500Den 2704 4 0 := by decide +kernel
private theorem r2500S2304N32 : Budget r2500Packed 2500 r2500Den 2304 32 2 := @join r2500Packed 2500 r2500Den 2304 16 16 1 1 r2500G144 r2500G145
private theorem r2500S2336N32 : Budget r2500Packed 2500 r2500Den 2336 32 2 := @join r2500Packed 2500 r2500Den 2336 16 16 1 1 r2500G146 r2500G147
private theorem r2500S2368N32 : Budget r2500Packed 2500 r2500Den 2368 32 38 := @join r2500Packed 2500 r2500Den 2368 16 16 1 37 r2500G148 r2500G149
private theorem r2500S2400N32 : Budget r2500Packed 2500 r2500Den 2400 32 54 := @join r2500Packed 2500 r2500Den 2400 16 16 30 24 r2500G150 r2500G151
private theorem r2500S2432N32 : Budget r2500Packed 2500 r2500Den 2432 32 38 := @join r2500Packed 2500 r2500Den 2432 16 16 16 22 r2500G152 r2500G153
private theorem r2500S2464N32 : Budget r2500Packed 2500 r2500Den 2464 32 37 := @join r2500Packed 2500 r2500Den 2464 16 16 20 17 r2500G154 r2500G155
private theorem r2500S2496N32 : Budget r2500Packed 2500 r2500Den 2496 32 53 := @join r2500Packed 2500 r2500Den 2496 16 16 24 29 r2500G156 r2500G157
private theorem r2500S2528N32 : Budget r2500Packed 2500 r2500Den 2528 32 33 := @join r2500Packed 2500 r2500Den 2528 16 16 15 18 r2500G158 r2500G159
private theorem r2500S2560N32 : Budget r2500Packed 2500 r2500Den 2560 32 86 := @join r2500Packed 2500 r2500Den 2560 16 16 33 53 r2500G160 r2500G161
private theorem r2500S2592N32 : Budget r2500Packed 2500 r2500Den 2592 32 190 := @join r2500Packed 2500 r2500Den 2592 16 16 108 82 r2500G162 r2500G163
private theorem r2500S2624N32 : Budget r2500Packed 2500 r2500Den 2624 32 196 := @join r2500Packed 2500 r2500Den 2624 16 16 65 131 r2500G164 r2500G165
private theorem r2500S2656N32 : Budget r2500Packed 2500 r2500Den 2656 32 245 := @join r2500Packed 2500 r2500Den 2656 16 16 90 155 r2500G166 r2500G167
private theorem r2500S2688N20 : Budget r2500Packed 2500 r2500Den 2688 20 5 := @join r2500Packed 2500 r2500Den 2688 16 4 5 0 r2500G168 r2500G169
private theorem r2500S2304N64 : Budget r2500Packed 2500 r2500Den 2304 64 4 := @join r2500Packed 2500 r2500Den 2304 32 32 2 2 r2500S2304N32 r2500S2336N32
private theorem r2500S2368N64 : Budget r2500Packed 2500 r2500Den 2368 64 92 := @join r2500Packed 2500 r2500Den 2368 32 32 38 54 r2500S2368N32 r2500S2400N32
private theorem r2500S2432N64 : Budget r2500Packed 2500 r2500Den 2432 64 75 := @join r2500Packed 2500 r2500Den 2432 32 32 38 37 r2500S2432N32 r2500S2464N32
private theorem r2500S2496N64 : Budget r2500Packed 2500 r2500Den 2496 64 86 := @join r2500Packed 2500 r2500Den 2496 32 32 53 33 r2500S2496N32 r2500S2528N32
private theorem r2500S2560N64 : Budget r2500Packed 2500 r2500Den 2560 64 276 := @join r2500Packed 2500 r2500Den 2560 32 32 86 190 r2500S2560N32 r2500S2592N32
private theorem r2500S2624N64 : Budget r2500Packed 2500 r2500Den 2624 64 441 := @join r2500Packed 2500 r2500Den 2624 32 32 196 245 r2500S2624N32 r2500S2656N32
private theorem r2500S2304N128 : Budget r2500Packed 2500 r2500Den 2304 128 96 := @join r2500Packed 2500 r2500Den 2304 64 64 4 92 r2500S2304N64 r2500S2368N64
private theorem r2500S2432N128 : Budget r2500Packed 2500 r2500Den 2432 128 161 := @join r2500Packed 2500 r2500Den 2432 64 64 75 86 r2500S2432N64 r2500S2496N64
private theorem r2500S2560N128 : Budget r2500Packed 2500 r2500Den 2560 128 717 := @join r2500Packed 2500 r2500Den 2560 64 64 276 441 r2500S2560N64 r2500S2624N64
private theorem r2500S2304N256 : Budget r2500Packed 2500 r2500Den 2304 256 257 := @join r2500Packed 2500 r2500Den 2304 128 128 96 161 r2500S2304N128 r2500S2432N128
private theorem r2500S2560N148 : Budget r2500Packed 2500 r2500Den 2560 148 722 := @join r2500Packed 2500 r2500Den 2560 128 20 717 5 r2500S2560N128 r2500S2688N20
private theorem r2500S2304N404 : Budget r2500Packed 2500 r2500Den 2304 404 979 := @join r2500Packed 2500 r2500Den 2304 256 148 257 722 r2500S2304N256 r2500S2560N148
theorem r2500Part3 : Budget r2500Packed 2500 r2500Den 2304 404 979 := r2500S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
