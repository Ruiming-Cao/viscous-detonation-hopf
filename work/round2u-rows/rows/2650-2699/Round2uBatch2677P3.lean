import Round2uBatch2677Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2677G144 : Budget r2677Packed 2677 r2677Den 2304 16 1 := by decide +kernel
private theorem r2677G145 : Budget r2677Packed 2677 r2677Den 2320 16 1 := by decide +kernel
private theorem r2677G146 : Budget r2677Packed 2677 r2677Den 2336 16 1 := by decide +kernel
private theorem r2677G147 : Budget r2677Packed 2677 r2677Den 2352 16 1 := by decide +kernel
private theorem r2677G148 : Budget r2677Packed 2677 r2677Den 2368 16 1 := by decide +kernel
private theorem r2677G149 : Budget r2677Packed 2677 r2677Den 2384 16 47 := by decide +kernel
private theorem r2677G150 : Budget r2677Packed 2677 r2677Den 2400 16 27 := by decide +kernel
private theorem r2677G151 : Budget r2677Packed 2677 r2677Den 2416 16 21 := by decide +kernel
private theorem r2677G152 : Budget r2677Packed 2677 r2677Den 2432 16 24 := by decide +kernel
private theorem r2677G153 : Budget r2677Packed 2677 r2677Den 2448 16 23 := by decide +kernel
private theorem r2677G154 : Budget r2677Packed 2677 r2677Den 2464 16 10 := by decide +kernel
private theorem r2677G155 : Budget r2677Packed 2677 r2677Den 2480 16 11 := by decide +kernel
private theorem r2677G156 : Budget r2677Packed 2677 r2677Den 2496 16 26 := by decide +kernel
private theorem r2677G157 : Budget r2677Packed 2677 r2677Den 2512 16 18 := by decide +kernel
private theorem r2677G158 : Budget r2677Packed 2677 r2677Den 2528 16 26 := by decide +kernel
private theorem r2677G159 : Budget r2677Packed 2677 r2677Den 2544 16 17 := by decide +kernel
private theorem r2677G160 : Budget r2677Packed 2677 r2677Den 2560 16 24 := by decide +kernel
private theorem r2677G161 : Budget r2677Packed 2677 r2677Den 2576 16 44 := by decide +kernel
private theorem r2677G162 : Budget r2677Packed 2677 r2677Den 2592 16 73 := by decide +kernel
private theorem r2677G163 : Budget r2677Packed 2677 r2677Den 2608 16 66 := by decide +kernel
private theorem r2677G164 : Budget r2677Packed 2677 r2677Den 2624 16 163 := by decide +kernel
private theorem r2677G165 : Budget r2677Packed 2677 r2677Den 2640 16 133 := by decide +kernel
private theorem r2677G166 : Budget r2677Packed 2677 r2677Den 2656 16 258 := by decide +kernel
private theorem r2677G167 : Budget r2677Packed 2677 r2677Den 2672 16 100 := by decide +kernel
private theorem r2677G168 : Budget r2677Packed 2677 r2677Den 2688 16 4 := by decide +kernel
private theorem r2677G169 : Budget r2677Packed 2677 r2677Den 2704 4 0 := by decide +kernel
private theorem r2677S2304N32 : Budget r2677Packed 2677 r2677Den 2304 32 2 := @join r2677Packed 2677 r2677Den 2304 16 16 1 1 r2677G144 r2677G145
private theorem r2677S2336N32 : Budget r2677Packed 2677 r2677Den 2336 32 2 := @join r2677Packed 2677 r2677Den 2336 16 16 1 1 r2677G146 r2677G147
private theorem r2677S2368N32 : Budget r2677Packed 2677 r2677Den 2368 32 48 := @join r2677Packed 2677 r2677Den 2368 16 16 1 47 r2677G148 r2677G149
private theorem r2677S2400N32 : Budget r2677Packed 2677 r2677Den 2400 32 48 := @join r2677Packed 2677 r2677Den 2400 16 16 27 21 r2677G150 r2677G151
private theorem r2677S2432N32 : Budget r2677Packed 2677 r2677Den 2432 32 47 := @join r2677Packed 2677 r2677Den 2432 16 16 24 23 r2677G152 r2677G153
private theorem r2677S2464N32 : Budget r2677Packed 2677 r2677Den 2464 32 21 := @join r2677Packed 2677 r2677Den 2464 16 16 10 11 r2677G154 r2677G155
private theorem r2677S2496N32 : Budget r2677Packed 2677 r2677Den 2496 32 44 := @join r2677Packed 2677 r2677Den 2496 16 16 26 18 r2677G156 r2677G157
private theorem r2677S2528N32 : Budget r2677Packed 2677 r2677Den 2528 32 43 := @join r2677Packed 2677 r2677Den 2528 16 16 26 17 r2677G158 r2677G159
private theorem r2677S2560N32 : Budget r2677Packed 2677 r2677Den 2560 32 68 := @join r2677Packed 2677 r2677Den 2560 16 16 24 44 r2677G160 r2677G161
private theorem r2677S2592N32 : Budget r2677Packed 2677 r2677Den 2592 32 139 := @join r2677Packed 2677 r2677Den 2592 16 16 73 66 r2677G162 r2677G163
private theorem r2677S2624N32 : Budget r2677Packed 2677 r2677Den 2624 32 296 := @join r2677Packed 2677 r2677Den 2624 16 16 163 133 r2677G164 r2677G165
private theorem r2677S2656N32 : Budget r2677Packed 2677 r2677Den 2656 32 358 := @join r2677Packed 2677 r2677Den 2656 16 16 258 100 r2677G166 r2677G167
private theorem r2677S2688N20 : Budget r2677Packed 2677 r2677Den 2688 20 4 := @join r2677Packed 2677 r2677Den 2688 16 4 4 0 r2677G168 r2677G169
private theorem r2677S2304N64 : Budget r2677Packed 2677 r2677Den 2304 64 4 := @join r2677Packed 2677 r2677Den 2304 32 32 2 2 r2677S2304N32 r2677S2336N32
private theorem r2677S2368N64 : Budget r2677Packed 2677 r2677Den 2368 64 96 := @join r2677Packed 2677 r2677Den 2368 32 32 48 48 r2677S2368N32 r2677S2400N32
private theorem r2677S2432N64 : Budget r2677Packed 2677 r2677Den 2432 64 68 := @join r2677Packed 2677 r2677Den 2432 32 32 47 21 r2677S2432N32 r2677S2464N32
private theorem r2677S2496N64 : Budget r2677Packed 2677 r2677Den 2496 64 87 := @join r2677Packed 2677 r2677Den 2496 32 32 44 43 r2677S2496N32 r2677S2528N32
private theorem r2677S2560N64 : Budget r2677Packed 2677 r2677Den 2560 64 207 := @join r2677Packed 2677 r2677Den 2560 32 32 68 139 r2677S2560N32 r2677S2592N32
private theorem r2677S2624N64 : Budget r2677Packed 2677 r2677Den 2624 64 654 := @join r2677Packed 2677 r2677Den 2624 32 32 296 358 r2677S2624N32 r2677S2656N32
private theorem r2677S2304N128 : Budget r2677Packed 2677 r2677Den 2304 128 100 := @join r2677Packed 2677 r2677Den 2304 64 64 4 96 r2677S2304N64 r2677S2368N64
private theorem r2677S2432N128 : Budget r2677Packed 2677 r2677Den 2432 128 155 := @join r2677Packed 2677 r2677Den 2432 64 64 68 87 r2677S2432N64 r2677S2496N64
private theorem r2677S2560N128 : Budget r2677Packed 2677 r2677Den 2560 128 861 := @join r2677Packed 2677 r2677Den 2560 64 64 207 654 r2677S2560N64 r2677S2624N64
private theorem r2677S2304N256 : Budget r2677Packed 2677 r2677Den 2304 256 255 := @join r2677Packed 2677 r2677Den 2304 128 128 100 155 r2677S2304N128 r2677S2432N128
private theorem r2677S2560N148 : Budget r2677Packed 2677 r2677Den 2560 148 865 := @join r2677Packed 2677 r2677Den 2560 128 20 861 4 r2677S2560N128 r2677S2688N20
private theorem r2677S2304N404 : Budget r2677Packed 2677 r2677Den 2304 404 1120 := @join r2677Packed 2677 r2677Den 2304 256 148 255 865 r2677S2304N256 r2677S2560N148
theorem r2677Part3 : Budget r2677Packed 2677 r2677Den 2304 404 1120 := r2677S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
