import Round2uBatch2631Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2631G144 : Budget r2631Packed 2631 r2631Den 2304 16 1 := by decide +kernel
private theorem r2631G145 : Budget r2631Packed 2631 r2631Den 2320 16 1 := by decide +kernel
private theorem r2631G146 : Budget r2631Packed 2631 r2631Den 2336 16 1 := by decide +kernel
private theorem r2631G147 : Budget r2631Packed 2631 r2631Den 2352 16 1 := by decide +kernel
private theorem r2631G148 : Budget r2631Packed 2631 r2631Den 2368 16 1 := by decide +kernel
private theorem r2631G149 : Budget r2631Packed 2631 r2631Den 2384 16 21 := by decide +kernel
private theorem r2631G150 : Budget r2631Packed 2631 r2631Den 2400 16 16 := by decide +kernel
private theorem r2631G151 : Budget r2631Packed 2631 r2631Den 2416 16 7 := by decide +kernel
private theorem r2631G152 : Budget r2631Packed 2631 r2631Den 2432 16 8 := by decide +kernel
private theorem r2631G153 : Budget r2631Packed 2631 r2631Den 2448 16 12 := by decide +kernel
private theorem r2631G154 : Budget r2631Packed 2631 r2631Den 2464 16 7 := by decide +kernel
private theorem r2631G155 : Budget r2631Packed 2631 r2631Den 2480 16 9 := by decide +kernel
private theorem r2631G156 : Budget r2631Packed 2631 r2631Den 2496 16 9 := by decide +kernel
private theorem r2631G157 : Budget r2631Packed 2631 r2631Den 2512 16 12 := by decide +kernel
private theorem r2631G158 : Budget r2631Packed 2631 r2631Den 2528 16 10 := by decide +kernel
private theorem r2631G159 : Budget r2631Packed 2631 r2631Den 2544 16 30 := by decide +kernel
private theorem r2631G160 : Budget r2631Packed 2631 r2631Den 2560 16 46 := by decide +kernel
private theorem r2631G161 : Budget r2631Packed 2631 r2631Den 2576 16 69 := by decide +kernel
private theorem r2631G162 : Budget r2631Packed 2631 r2631Den 2592 16 179 := by decide +kernel
private theorem r2631G163 : Budget r2631Packed 2631 r2631Den 2608 16 137 := by decide +kernel
private theorem r2631G164 : Budget r2631Packed 2631 r2631Den 2624 16 142 := by decide +kernel
private theorem r2631G165 : Budget r2631Packed 2631 r2631Den 2640 16 78 := by decide +kernel
private theorem r2631G166 : Budget r2631Packed 2631 r2631Den 2656 16 82 := by decide +kernel
private theorem r2631G167 : Budget r2631Packed 2631 r2631Den 2672 16 89 := by decide +kernel
private theorem r2631G168 : Budget r2631Packed 2631 r2631Den 2688 16 3 := by decide +kernel
private theorem r2631G169 : Budget r2631Packed 2631 r2631Den 2704 4 0 := by decide +kernel
private theorem r2631S2304N32 : Budget r2631Packed 2631 r2631Den 2304 32 2 := @join r2631Packed 2631 r2631Den 2304 16 16 1 1 r2631G144 r2631G145
private theorem r2631S2336N32 : Budget r2631Packed 2631 r2631Den 2336 32 2 := @join r2631Packed 2631 r2631Den 2336 16 16 1 1 r2631G146 r2631G147
private theorem r2631S2368N32 : Budget r2631Packed 2631 r2631Den 2368 32 22 := @join r2631Packed 2631 r2631Den 2368 16 16 1 21 r2631G148 r2631G149
private theorem r2631S2400N32 : Budget r2631Packed 2631 r2631Den 2400 32 23 := @join r2631Packed 2631 r2631Den 2400 16 16 16 7 r2631G150 r2631G151
private theorem r2631S2432N32 : Budget r2631Packed 2631 r2631Den 2432 32 20 := @join r2631Packed 2631 r2631Den 2432 16 16 8 12 r2631G152 r2631G153
private theorem r2631S2464N32 : Budget r2631Packed 2631 r2631Den 2464 32 16 := @join r2631Packed 2631 r2631Den 2464 16 16 7 9 r2631G154 r2631G155
private theorem r2631S2496N32 : Budget r2631Packed 2631 r2631Den 2496 32 21 := @join r2631Packed 2631 r2631Den 2496 16 16 9 12 r2631G156 r2631G157
private theorem r2631S2528N32 : Budget r2631Packed 2631 r2631Den 2528 32 40 := @join r2631Packed 2631 r2631Den 2528 16 16 10 30 r2631G158 r2631G159
private theorem r2631S2560N32 : Budget r2631Packed 2631 r2631Den 2560 32 115 := @join r2631Packed 2631 r2631Den 2560 16 16 46 69 r2631G160 r2631G161
private theorem r2631S2592N32 : Budget r2631Packed 2631 r2631Den 2592 32 316 := @join r2631Packed 2631 r2631Den 2592 16 16 179 137 r2631G162 r2631G163
private theorem r2631S2624N32 : Budget r2631Packed 2631 r2631Den 2624 32 220 := @join r2631Packed 2631 r2631Den 2624 16 16 142 78 r2631G164 r2631G165
private theorem r2631S2656N32 : Budget r2631Packed 2631 r2631Den 2656 32 171 := @join r2631Packed 2631 r2631Den 2656 16 16 82 89 r2631G166 r2631G167
private theorem r2631S2688N20 : Budget r2631Packed 2631 r2631Den 2688 20 3 := @join r2631Packed 2631 r2631Den 2688 16 4 3 0 r2631G168 r2631G169
private theorem r2631S2304N64 : Budget r2631Packed 2631 r2631Den 2304 64 4 := @join r2631Packed 2631 r2631Den 2304 32 32 2 2 r2631S2304N32 r2631S2336N32
private theorem r2631S2368N64 : Budget r2631Packed 2631 r2631Den 2368 64 45 := @join r2631Packed 2631 r2631Den 2368 32 32 22 23 r2631S2368N32 r2631S2400N32
private theorem r2631S2432N64 : Budget r2631Packed 2631 r2631Den 2432 64 36 := @join r2631Packed 2631 r2631Den 2432 32 32 20 16 r2631S2432N32 r2631S2464N32
private theorem r2631S2496N64 : Budget r2631Packed 2631 r2631Den 2496 64 61 := @join r2631Packed 2631 r2631Den 2496 32 32 21 40 r2631S2496N32 r2631S2528N32
private theorem r2631S2560N64 : Budget r2631Packed 2631 r2631Den 2560 64 431 := @join r2631Packed 2631 r2631Den 2560 32 32 115 316 r2631S2560N32 r2631S2592N32
private theorem r2631S2624N64 : Budget r2631Packed 2631 r2631Den 2624 64 391 := @join r2631Packed 2631 r2631Den 2624 32 32 220 171 r2631S2624N32 r2631S2656N32
private theorem r2631S2304N128 : Budget r2631Packed 2631 r2631Den 2304 128 49 := @join r2631Packed 2631 r2631Den 2304 64 64 4 45 r2631S2304N64 r2631S2368N64
private theorem r2631S2432N128 : Budget r2631Packed 2631 r2631Den 2432 128 97 := @join r2631Packed 2631 r2631Den 2432 64 64 36 61 r2631S2432N64 r2631S2496N64
private theorem r2631S2560N128 : Budget r2631Packed 2631 r2631Den 2560 128 822 := @join r2631Packed 2631 r2631Den 2560 64 64 431 391 r2631S2560N64 r2631S2624N64
private theorem r2631S2304N256 : Budget r2631Packed 2631 r2631Den 2304 256 146 := @join r2631Packed 2631 r2631Den 2304 128 128 49 97 r2631S2304N128 r2631S2432N128
private theorem r2631S2560N148 : Budget r2631Packed 2631 r2631Den 2560 148 825 := @join r2631Packed 2631 r2631Den 2560 128 20 822 3 r2631S2560N128 r2631S2688N20
private theorem r2631S2304N404 : Budget r2631Packed 2631 r2631Den 2304 404 971 := @join r2631Packed 2631 r2631Den 2304 256 148 146 825 r2631S2304N256 r2631S2560N148
theorem r2631Part3 : Budget r2631Packed 2631 r2631Den 2304 404 971 := r2631S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
