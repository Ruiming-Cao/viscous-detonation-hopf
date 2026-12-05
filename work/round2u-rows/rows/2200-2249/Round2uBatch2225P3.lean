import Round2uBatch2225Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2225G144 : Budget r2225Packed 2225 r2225Den 2304 16 2 := by decide +kernel
private theorem r2225G145 : Budget r2225Packed 2225 r2225Den 2320 16 3 := by decide +kernel
private theorem r2225G146 : Budget r2225Packed 2225 r2225Den 2336 16 1 := by decide +kernel
private theorem r2225G147 : Budget r2225Packed 2225 r2225Den 2352 16 1 := by decide +kernel
private theorem r2225G148 : Budget r2225Packed 2225 r2225Den 2368 16 1 := by decide +kernel
private theorem r2225G149 : Budget r2225Packed 2225 r2225Den 2384 16 1 := by decide +kernel
private theorem r2225G150 : Budget r2225Packed 2225 r2225Den 2400 16 1 := by decide +kernel
private theorem r2225G151 : Budget r2225Packed 2225 r2225Den 2416 16 1 := by decide +kernel
private theorem r2225G152 : Budget r2225Packed 2225 r2225Den 2432 16 1 := by decide +kernel
private theorem r2225G153 : Budget r2225Packed 2225 r2225Den 2448 16 1 := by decide +kernel
private theorem r2225G154 : Budget r2225Packed 2225 r2225Den 2464 16 1 := by decide +kernel
private theorem r2225G155 : Budget r2225Packed 2225 r2225Den 2480 16 1 := by decide +kernel
private theorem r2225G156 : Budget r2225Packed 2225 r2225Den 2496 16 1 := by decide +kernel
private theorem r2225G157 : Budget r2225Packed 2225 r2225Den 2512 16 1 := by decide +kernel
private theorem r2225G158 : Budget r2225Packed 2225 r2225Den 2528 16 1 := by decide +kernel
private theorem r2225G159 : Budget r2225Packed 2225 r2225Den 2544 16 1 := by decide +kernel
private theorem r2225G160 : Budget r2225Packed 2225 r2225Den 2560 16 1 := by decide +kernel
private theorem r2225G161 : Budget r2225Packed 2225 r2225Den 2576 16 1 := by decide +kernel
private theorem r2225G162 : Budget r2225Packed 2225 r2225Den 2592 16 1 := by decide +kernel
private theorem r2225G163 : Budget r2225Packed 2225 r2225Den 2608 16 2 := by decide +kernel
private theorem r2225G164 : Budget r2225Packed 2225 r2225Den 2624 16 2 := by decide +kernel
private theorem r2225G165 : Budget r2225Packed 2225 r2225Den 2640 16 2 := by decide +kernel
private theorem r2225G166 : Budget r2225Packed 2225 r2225Den 2656 16 3 := by decide +kernel
private theorem r2225G167 : Budget r2225Packed 2225 r2225Den 2672 16 3 := by decide +kernel
private theorem r2225G168 : Budget r2225Packed 2225 r2225Den 2688 16 1 := by decide +kernel
private theorem r2225G169 : Budget r2225Packed 2225 r2225Den 2704 4 0 := by decide +kernel
private theorem r2225S2304N32 : Budget r2225Packed 2225 r2225Den 2304 32 5 := @join r2225Packed 2225 r2225Den 2304 16 16 2 3 r2225G144 r2225G145
private theorem r2225S2336N32 : Budget r2225Packed 2225 r2225Den 2336 32 2 := @join r2225Packed 2225 r2225Den 2336 16 16 1 1 r2225G146 r2225G147
private theorem r2225S2368N32 : Budget r2225Packed 2225 r2225Den 2368 32 2 := @join r2225Packed 2225 r2225Den 2368 16 16 1 1 r2225G148 r2225G149
private theorem r2225S2400N32 : Budget r2225Packed 2225 r2225Den 2400 32 2 := @join r2225Packed 2225 r2225Den 2400 16 16 1 1 r2225G150 r2225G151
private theorem r2225S2432N32 : Budget r2225Packed 2225 r2225Den 2432 32 2 := @join r2225Packed 2225 r2225Den 2432 16 16 1 1 r2225G152 r2225G153
private theorem r2225S2464N32 : Budget r2225Packed 2225 r2225Den 2464 32 2 := @join r2225Packed 2225 r2225Den 2464 16 16 1 1 r2225G154 r2225G155
private theorem r2225S2496N32 : Budget r2225Packed 2225 r2225Den 2496 32 2 := @join r2225Packed 2225 r2225Den 2496 16 16 1 1 r2225G156 r2225G157
private theorem r2225S2528N32 : Budget r2225Packed 2225 r2225Den 2528 32 2 := @join r2225Packed 2225 r2225Den 2528 16 16 1 1 r2225G158 r2225G159
private theorem r2225S2560N32 : Budget r2225Packed 2225 r2225Den 2560 32 2 := @join r2225Packed 2225 r2225Den 2560 16 16 1 1 r2225G160 r2225G161
private theorem r2225S2592N32 : Budget r2225Packed 2225 r2225Den 2592 32 3 := @join r2225Packed 2225 r2225Den 2592 16 16 1 2 r2225G162 r2225G163
private theorem r2225S2624N32 : Budget r2225Packed 2225 r2225Den 2624 32 4 := @join r2225Packed 2225 r2225Den 2624 16 16 2 2 r2225G164 r2225G165
private theorem r2225S2656N32 : Budget r2225Packed 2225 r2225Den 2656 32 6 := @join r2225Packed 2225 r2225Den 2656 16 16 3 3 r2225G166 r2225G167
private theorem r2225S2688N20 : Budget r2225Packed 2225 r2225Den 2688 20 1 := @join r2225Packed 2225 r2225Den 2688 16 4 1 0 r2225G168 r2225G169
private theorem r2225S2304N64 : Budget r2225Packed 2225 r2225Den 2304 64 7 := @join r2225Packed 2225 r2225Den 2304 32 32 5 2 r2225S2304N32 r2225S2336N32
private theorem r2225S2368N64 : Budget r2225Packed 2225 r2225Den 2368 64 4 := @join r2225Packed 2225 r2225Den 2368 32 32 2 2 r2225S2368N32 r2225S2400N32
private theorem r2225S2432N64 : Budget r2225Packed 2225 r2225Den 2432 64 4 := @join r2225Packed 2225 r2225Den 2432 32 32 2 2 r2225S2432N32 r2225S2464N32
private theorem r2225S2496N64 : Budget r2225Packed 2225 r2225Den 2496 64 4 := @join r2225Packed 2225 r2225Den 2496 32 32 2 2 r2225S2496N32 r2225S2528N32
private theorem r2225S2560N64 : Budget r2225Packed 2225 r2225Den 2560 64 5 := @join r2225Packed 2225 r2225Den 2560 32 32 2 3 r2225S2560N32 r2225S2592N32
private theorem r2225S2624N64 : Budget r2225Packed 2225 r2225Den 2624 64 10 := @join r2225Packed 2225 r2225Den 2624 32 32 4 6 r2225S2624N32 r2225S2656N32
private theorem r2225S2304N128 : Budget r2225Packed 2225 r2225Den 2304 128 11 := @join r2225Packed 2225 r2225Den 2304 64 64 7 4 r2225S2304N64 r2225S2368N64
private theorem r2225S2432N128 : Budget r2225Packed 2225 r2225Den 2432 128 8 := @join r2225Packed 2225 r2225Den 2432 64 64 4 4 r2225S2432N64 r2225S2496N64
private theorem r2225S2560N128 : Budget r2225Packed 2225 r2225Den 2560 128 15 := @join r2225Packed 2225 r2225Den 2560 64 64 5 10 r2225S2560N64 r2225S2624N64
private theorem r2225S2304N256 : Budget r2225Packed 2225 r2225Den 2304 256 19 := @join r2225Packed 2225 r2225Den 2304 128 128 11 8 r2225S2304N128 r2225S2432N128
private theorem r2225S2560N148 : Budget r2225Packed 2225 r2225Den 2560 148 16 := @join r2225Packed 2225 r2225Den 2560 128 20 15 1 r2225S2560N128 r2225S2688N20
private theorem r2225S2304N404 : Budget r2225Packed 2225 r2225Den 2304 404 35 := @join r2225Packed 2225 r2225Den 2304 256 148 19 16 r2225S2304N256 r2225S2560N148
theorem r2225Part3 : Budget r2225Packed 2225 r2225Den 2304 404 35 := r2225S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
