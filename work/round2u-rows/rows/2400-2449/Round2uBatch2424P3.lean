import Round2uBatch2424Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2424G144 : Budget r2424Packed 2424 r2424Den 2304 16 1 := by decide +kernel
private theorem r2424G145 : Budget r2424Packed 2424 r2424Den 2320 16 1 := by decide +kernel
private theorem r2424G146 : Budget r2424Packed 2424 r2424Den 2336 16 1 := by decide +kernel
private theorem r2424G147 : Budget r2424Packed 2424 r2424Den 2352 16 1 := by decide +kernel
private theorem r2424G148 : Budget r2424Packed 2424 r2424Den 2368 16 1 := by decide +kernel
private theorem r2424G149 : Budget r2424Packed 2424 r2424Den 2384 16 15 := by decide +kernel
private theorem r2424G150 : Budget r2424Packed 2424 r2424Den 2400 16 21 := by decide +kernel
private theorem r2424G151 : Budget r2424Packed 2424 r2424Den 2416 16 8 := by decide +kernel
private theorem r2424G152 : Budget r2424Packed 2424 r2424Den 2432 16 24 := by decide +kernel
private theorem r2424G153 : Budget r2424Packed 2424 r2424Den 2448 16 10 := by decide +kernel
private theorem r2424G154 : Budget r2424Packed 2424 r2424Den 2464 16 11 := by decide +kernel
private theorem r2424G155 : Budget r2424Packed 2424 r2424Den 2480 16 7 := by decide +kernel
private theorem r2424G156 : Budget r2424Packed 2424 r2424Den 2496 16 9 := by decide +kernel
private theorem r2424G157 : Budget r2424Packed 2424 r2424Den 2512 16 19 := by decide +kernel
private theorem r2424G158 : Budget r2424Packed 2424 r2424Den 2528 16 12 := by decide +kernel
private theorem r2424G159 : Budget r2424Packed 2424 r2424Den 2544 16 21 := by decide +kernel
private theorem r2424G160 : Budget r2424Packed 2424 r2424Den 2560 16 24 := by decide +kernel
private theorem r2424G161 : Budget r2424Packed 2424 r2424Den 2576 16 36 := by decide +kernel
private theorem r2424G162 : Budget r2424Packed 2424 r2424Den 2592 16 32 := by decide +kernel
private theorem r2424G163 : Budget r2424Packed 2424 r2424Den 2608 16 52 := by decide +kernel
private theorem r2424G164 : Budget r2424Packed 2424 r2424Den 2624 16 66 := by decide +kernel
private theorem r2424G165 : Budget r2424Packed 2424 r2424Den 2640 16 60 := by decide +kernel
private theorem r2424G166 : Budget r2424Packed 2424 r2424Den 2656 16 59 := by decide +kernel
private theorem r2424G167 : Budget r2424Packed 2424 r2424Den 2672 16 39 := by decide +kernel
private theorem r2424G168 : Budget r2424Packed 2424 r2424Den 2688 16 3 := by decide +kernel
private theorem r2424G169 : Budget r2424Packed 2424 r2424Den 2704 4 0 := by decide +kernel
private theorem r2424S2304N32 : Budget r2424Packed 2424 r2424Den 2304 32 2 := @join r2424Packed 2424 r2424Den 2304 16 16 1 1 r2424G144 r2424G145
private theorem r2424S2336N32 : Budget r2424Packed 2424 r2424Den 2336 32 2 := @join r2424Packed 2424 r2424Den 2336 16 16 1 1 r2424G146 r2424G147
private theorem r2424S2368N32 : Budget r2424Packed 2424 r2424Den 2368 32 16 := @join r2424Packed 2424 r2424Den 2368 16 16 1 15 r2424G148 r2424G149
private theorem r2424S2400N32 : Budget r2424Packed 2424 r2424Den 2400 32 29 := @join r2424Packed 2424 r2424Den 2400 16 16 21 8 r2424G150 r2424G151
private theorem r2424S2432N32 : Budget r2424Packed 2424 r2424Den 2432 32 34 := @join r2424Packed 2424 r2424Den 2432 16 16 24 10 r2424G152 r2424G153
private theorem r2424S2464N32 : Budget r2424Packed 2424 r2424Den 2464 32 18 := @join r2424Packed 2424 r2424Den 2464 16 16 11 7 r2424G154 r2424G155
private theorem r2424S2496N32 : Budget r2424Packed 2424 r2424Den 2496 32 28 := @join r2424Packed 2424 r2424Den 2496 16 16 9 19 r2424G156 r2424G157
private theorem r2424S2528N32 : Budget r2424Packed 2424 r2424Den 2528 32 33 := @join r2424Packed 2424 r2424Den 2528 16 16 12 21 r2424G158 r2424G159
private theorem r2424S2560N32 : Budget r2424Packed 2424 r2424Den 2560 32 60 := @join r2424Packed 2424 r2424Den 2560 16 16 24 36 r2424G160 r2424G161
private theorem r2424S2592N32 : Budget r2424Packed 2424 r2424Den 2592 32 84 := @join r2424Packed 2424 r2424Den 2592 16 16 32 52 r2424G162 r2424G163
private theorem r2424S2624N32 : Budget r2424Packed 2424 r2424Den 2624 32 126 := @join r2424Packed 2424 r2424Den 2624 16 16 66 60 r2424G164 r2424G165
private theorem r2424S2656N32 : Budget r2424Packed 2424 r2424Den 2656 32 98 := @join r2424Packed 2424 r2424Den 2656 16 16 59 39 r2424G166 r2424G167
private theorem r2424S2688N20 : Budget r2424Packed 2424 r2424Den 2688 20 3 := @join r2424Packed 2424 r2424Den 2688 16 4 3 0 r2424G168 r2424G169
private theorem r2424S2304N64 : Budget r2424Packed 2424 r2424Den 2304 64 4 := @join r2424Packed 2424 r2424Den 2304 32 32 2 2 r2424S2304N32 r2424S2336N32
private theorem r2424S2368N64 : Budget r2424Packed 2424 r2424Den 2368 64 45 := @join r2424Packed 2424 r2424Den 2368 32 32 16 29 r2424S2368N32 r2424S2400N32
private theorem r2424S2432N64 : Budget r2424Packed 2424 r2424Den 2432 64 52 := @join r2424Packed 2424 r2424Den 2432 32 32 34 18 r2424S2432N32 r2424S2464N32
private theorem r2424S2496N64 : Budget r2424Packed 2424 r2424Den 2496 64 61 := @join r2424Packed 2424 r2424Den 2496 32 32 28 33 r2424S2496N32 r2424S2528N32
private theorem r2424S2560N64 : Budget r2424Packed 2424 r2424Den 2560 64 144 := @join r2424Packed 2424 r2424Den 2560 32 32 60 84 r2424S2560N32 r2424S2592N32
private theorem r2424S2624N64 : Budget r2424Packed 2424 r2424Den 2624 64 224 := @join r2424Packed 2424 r2424Den 2624 32 32 126 98 r2424S2624N32 r2424S2656N32
private theorem r2424S2304N128 : Budget r2424Packed 2424 r2424Den 2304 128 49 := @join r2424Packed 2424 r2424Den 2304 64 64 4 45 r2424S2304N64 r2424S2368N64
private theorem r2424S2432N128 : Budget r2424Packed 2424 r2424Den 2432 128 113 := @join r2424Packed 2424 r2424Den 2432 64 64 52 61 r2424S2432N64 r2424S2496N64
private theorem r2424S2560N128 : Budget r2424Packed 2424 r2424Den 2560 128 368 := @join r2424Packed 2424 r2424Den 2560 64 64 144 224 r2424S2560N64 r2424S2624N64
private theorem r2424S2304N256 : Budget r2424Packed 2424 r2424Den 2304 256 162 := @join r2424Packed 2424 r2424Den 2304 128 128 49 113 r2424S2304N128 r2424S2432N128
private theorem r2424S2560N148 : Budget r2424Packed 2424 r2424Den 2560 148 371 := @join r2424Packed 2424 r2424Den 2560 128 20 368 3 r2424S2560N128 r2424S2688N20
private theorem r2424S2304N404 : Budget r2424Packed 2424 r2424Den 2304 404 533 := @join r2424Packed 2424 r2424Den 2304 256 148 162 371 r2424S2304N256 r2424S2560N148
theorem r2424Part3 : Budget r2424Packed 2424 r2424Den 2304 404 533 := r2424S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
