import Round2uBatch1225Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1225G144 : Budget r1225Packed 1225 r1225Den 2304 16 1 := by decide +kernel
private theorem r1225G145 : Budget r1225Packed 1225 r1225Den 2320 16 1 := by decide +kernel
private theorem r1225G146 : Budget r1225Packed 1225 r1225Den 2336 16 1 := by decide +kernel
private theorem r1225G147 : Budget r1225Packed 1225 r1225Den 2352 16 1 := by decide +kernel
private theorem r1225G148 : Budget r1225Packed 1225 r1225Den 2368 16 1 := by decide +kernel
private theorem r1225G149 : Budget r1225Packed 1225 r1225Den 2384 16 1 := by decide +kernel
private theorem r1225G150 : Budget r1225Packed 1225 r1225Den 2400 16 1 := by decide +kernel
private theorem r1225G151 : Budget r1225Packed 1225 r1225Den 2416 16 1 := by decide +kernel
private theorem r1225G152 : Budget r1225Packed 1225 r1225Den 2432 16 1 := by decide +kernel
private theorem r1225G153 : Budget r1225Packed 1225 r1225Den 2448 16 1 := by decide +kernel
private theorem r1225G154 : Budget r1225Packed 1225 r1225Den 2464 16 1 := by decide +kernel
private theorem r1225G155 : Budget r1225Packed 1225 r1225Den 2480 16 1 := by decide +kernel
private theorem r1225G156 : Budget r1225Packed 1225 r1225Den 2496 16 1 := by decide +kernel
private theorem r1225G157 : Budget r1225Packed 1225 r1225Den 2512 16 1 := by decide +kernel
private theorem r1225G158 : Budget r1225Packed 1225 r1225Den 2528 16 1 := by decide +kernel
private theorem r1225G159 : Budget r1225Packed 1225 r1225Den 2544 16 1 := by decide +kernel
private theorem r1225G160 : Budget r1225Packed 1225 r1225Den 2560 16 1 := by decide +kernel
private theorem r1225G161 : Budget r1225Packed 1225 r1225Den 2576 16 1 := by decide +kernel
private theorem r1225G162 : Budget r1225Packed 1225 r1225Den 2592 16 1 := by decide +kernel
private theorem r1225G163 : Budget r1225Packed 1225 r1225Den 2608 16 1 := by decide +kernel
private theorem r1225G164 : Budget r1225Packed 1225 r1225Den 2624 16 1 := by decide +kernel
private theorem r1225G165 : Budget r1225Packed 1225 r1225Den 2640 16 1 := by decide +kernel
private theorem r1225G166 : Budget r1225Packed 1225 r1225Den 2656 16 1 := by decide +kernel
private theorem r1225G167 : Budget r1225Packed 1225 r1225Den 2672 16 1 := by decide +kernel
private theorem r1225G168 : Budget r1225Packed 1225 r1225Den 2688 16 1 := by decide +kernel
private theorem r1225G169 : Budget r1225Packed 1225 r1225Den 2704 4 0 := by decide +kernel
private theorem r1225S2304N32 : Budget r1225Packed 1225 r1225Den 2304 32 2 := @join r1225Packed 1225 r1225Den 2304 16 16 1 1 r1225G144 r1225G145
private theorem r1225S2336N32 : Budget r1225Packed 1225 r1225Den 2336 32 2 := @join r1225Packed 1225 r1225Den 2336 16 16 1 1 r1225G146 r1225G147
private theorem r1225S2368N32 : Budget r1225Packed 1225 r1225Den 2368 32 2 := @join r1225Packed 1225 r1225Den 2368 16 16 1 1 r1225G148 r1225G149
private theorem r1225S2400N32 : Budget r1225Packed 1225 r1225Den 2400 32 2 := @join r1225Packed 1225 r1225Den 2400 16 16 1 1 r1225G150 r1225G151
private theorem r1225S2432N32 : Budget r1225Packed 1225 r1225Den 2432 32 2 := @join r1225Packed 1225 r1225Den 2432 16 16 1 1 r1225G152 r1225G153
private theorem r1225S2464N32 : Budget r1225Packed 1225 r1225Den 2464 32 2 := @join r1225Packed 1225 r1225Den 2464 16 16 1 1 r1225G154 r1225G155
private theorem r1225S2496N32 : Budget r1225Packed 1225 r1225Den 2496 32 2 := @join r1225Packed 1225 r1225Den 2496 16 16 1 1 r1225G156 r1225G157
private theorem r1225S2528N32 : Budget r1225Packed 1225 r1225Den 2528 32 2 := @join r1225Packed 1225 r1225Den 2528 16 16 1 1 r1225G158 r1225G159
private theorem r1225S2560N32 : Budget r1225Packed 1225 r1225Den 2560 32 2 := @join r1225Packed 1225 r1225Den 2560 16 16 1 1 r1225G160 r1225G161
private theorem r1225S2592N32 : Budget r1225Packed 1225 r1225Den 2592 32 2 := @join r1225Packed 1225 r1225Den 2592 16 16 1 1 r1225G162 r1225G163
private theorem r1225S2624N32 : Budget r1225Packed 1225 r1225Den 2624 32 2 := @join r1225Packed 1225 r1225Den 2624 16 16 1 1 r1225G164 r1225G165
private theorem r1225S2656N32 : Budget r1225Packed 1225 r1225Den 2656 32 2 := @join r1225Packed 1225 r1225Den 2656 16 16 1 1 r1225G166 r1225G167
private theorem r1225S2688N20 : Budget r1225Packed 1225 r1225Den 2688 20 1 := @join r1225Packed 1225 r1225Den 2688 16 4 1 0 r1225G168 r1225G169
private theorem r1225S2304N64 : Budget r1225Packed 1225 r1225Den 2304 64 4 := @join r1225Packed 1225 r1225Den 2304 32 32 2 2 r1225S2304N32 r1225S2336N32
private theorem r1225S2368N64 : Budget r1225Packed 1225 r1225Den 2368 64 4 := @join r1225Packed 1225 r1225Den 2368 32 32 2 2 r1225S2368N32 r1225S2400N32
private theorem r1225S2432N64 : Budget r1225Packed 1225 r1225Den 2432 64 4 := @join r1225Packed 1225 r1225Den 2432 32 32 2 2 r1225S2432N32 r1225S2464N32
private theorem r1225S2496N64 : Budget r1225Packed 1225 r1225Den 2496 64 4 := @join r1225Packed 1225 r1225Den 2496 32 32 2 2 r1225S2496N32 r1225S2528N32
private theorem r1225S2560N64 : Budget r1225Packed 1225 r1225Den 2560 64 4 := @join r1225Packed 1225 r1225Den 2560 32 32 2 2 r1225S2560N32 r1225S2592N32
private theorem r1225S2624N64 : Budget r1225Packed 1225 r1225Den 2624 64 4 := @join r1225Packed 1225 r1225Den 2624 32 32 2 2 r1225S2624N32 r1225S2656N32
private theorem r1225S2304N128 : Budget r1225Packed 1225 r1225Den 2304 128 8 := @join r1225Packed 1225 r1225Den 2304 64 64 4 4 r1225S2304N64 r1225S2368N64
private theorem r1225S2432N128 : Budget r1225Packed 1225 r1225Den 2432 128 8 := @join r1225Packed 1225 r1225Den 2432 64 64 4 4 r1225S2432N64 r1225S2496N64
private theorem r1225S2560N128 : Budget r1225Packed 1225 r1225Den 2560 128 8 := @join r1225Packed 1225 r1225Den 2560 64 64 4 4 r1225S2560N64 r1225S2624N64
private theorem r1225S2304N256 : Budget r1225Packed 1225 r1225Den 2304 256 16 := @join r1225Packed 1225 r1225Den 2304 128 128 8 8 r1225S2304N128 r1225S2432N128
private theorem r1225S2560N148 : Budget r1225Packed 1225 r1225Den 2560 148 9 := @join r1225Packed 1225 r1225Den 2560 128 20 8 1 r1225S2560N128 r1225S2688N20
private theorem r1225S2304N404 : Budget r1225Packed 1225 r1225Den 2304 404 25 := @join r1225Packed 1225 r1225Den 2304 256 148 16 9 r1225S2304N256 r1225S2560N148
theorem r1225Part3 : Budget r1225Packed 1225 r1225Den 2304 404 25 := r1225S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
