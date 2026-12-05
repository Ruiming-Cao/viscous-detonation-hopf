import Round2uBatch2421Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2421G144 : Budget r2421Packed 2421 r2421Den 2304 16 1 := by decide +kernel
private theorem r2421G145 : Budget r2421Packed 2421 r2421Den 2320 16 1 := by decide +kernel
private theorem r2421G146 : Budget r2421Packed 2421 r2421Den 2336 16 1 := by decide +kernel
private theorem r2421G147 : Budget r2421Packed 2421 r2421Den 2352 16 1 := by decide +kernel
private theorem r2421G148 : Budget r2421Packed 2421 r2421Den 2368 16 2 := by decide +kernel
private theorem r2421G149 : Budget r2421Packed 2421 r2421Den 2384 16 78 := by decide +kernel
private theorem r2421G150 : Budget r2421Packed 2421 r2421Den 2400 16 24 := by decide +kernel
private theorem r2421G151 : Budget r2421Packed 2421 r2421Den 2416 16 40 := by decide +kernel
private theorem r2421G152 : Budget r2421Packed 2421 r2421Den 2432 16 28 := by decide +kernel
private theorem r2421G153 : Budget r2421Packed 2421 r2421Den 2448 16 28 := by decide +kernel
private theorem r2421G154 : Budget r2421Packed 2421 r2421Den 2464 16 22 := by decide +kernel
private theorem r2421G155 : Budget r2421Packed 2421 r2421Den 2480 16 27 := by decide +kernel
private theorem r2421G156 : Budget r2421Packed 2421 r2421Den 2496 16 35 := by decide +kernel
private theorem r2421G157 : Budget r2421Packed 2421 r2421Den 2512 16 37 := by decide +kernel
private theorem r2421G158 : Budget r2421Packed 2421 r2421Den 2528 16 43 := by decide +kernel
private theorem r2421G159 : Budget r2421Packed 2421 r2421Den 2544 16 62 := by decide +kernel
private theorem r2421G160 : Budget r2421Packed 2421 r2421Den 2560 16 51 := by decide +kernel
private theorem r2421G161 : Budget r2421Packed 2421 r2421Den 2576 16 94 := by decide +kernel
private theorem r2421G162 : Budget r2421Packed 2421 r2421Den 2592 16 82 := by decide +kernel
private theorem r2421G163 : Budget r2421Packed 2421 r2421Den 2608 16 95 := by decide +kernel
private theorem r2421G164 : Budget r2421Packed 2421 r2421Den 2624 16 161 := by decide +kernel
private theorem r2421G165 : Budget r2421Packed 2421 r2421Den 2640 16 207 := by decide +kernel
private theorem r2421G166 : Budget r2421Packed 2421 r2421Den 2656 16 391 := by decide +kernel
private theorem r2421G167 : Budget r2421Packed 2421 r2421Den 2672 16 150 := by decide +kernel
private theorem r2421G168 : Budget r2421Packed 2421 r2421Den 2688 16 10 := by decide +kernel
private theorem r2421G169 : Budget r2421Packed 2421 r2421Den 2704 4 0 := by decide +kernel
private theorem r2421S2304N32 : Budget r2421Packed 2421 r2421Den 2304 32 2 := @join r2421Packed 2421 r2421Den 2304 16 16 1 1 r2421G144 r2421G145
private theorem r2421S2336N32 : Budget r2421Packed 2421 r2421Den 2336 32 2 := @join r2421Packed 2421 r2421Den 2336 16 16 1 1 r2421G146 r2421G147
private theorem r2421S2368N32 : Budget r2421Packed 2421 r2421Den 2368 32 80 := @join r2421Packed 2421 r2421Den 2368 16 16 2 78 r2421G148 r2421G149
private theorem r2421S2400N32 : Budget r2421Packed 2421 r2421Den 2400 32 64 := @join r2421Packed 2421 r2421Den 2400 16 16 24 40 r2421G150 r2421G151
private theorem r2421S2432N32 : Budget r2421Packed 2421 r2421Den 2432 32 56 := @join r2421Packed 2421 r2421Den 2432 16 16 28 28 r2421G152 r2421G153
private theorem r2421S2464N32 : Budget r2421Packed 2421 r2421Den 2464 32 49 := @join r2421Packed 2421 r2421Den 2464 16 16 22 27 r2421G154 r2421G155
private theorem r2421S2496N32 : Budget r2421Packed 2421 r2421Den 2496 32 72 := @join r2421Packed 2421 r2421Den 2496 16 16 35 37 r2421G156 r2421G157
private theorem r2421S2528N32 : Budget r2421Packed 2421 r2421Den 2528 32 105 := @join r2421Packed 2421 r2421Den 2528 16 16 43 62 r2421G158 r2421G159
private theorem r2421S2560N32 : Budget r2421Packed 2421 r2421Den 2560 32 145 := @join r2421Packed 2421 r2421Den 2560 16 16 51 94 r2421G160 r2421G161
private theorem r2421S2592N32 : Budget r2421Packed 2421 r2421Den 2592 32 177 := @join r2421Packed 2421 r2421Den 2592 16 16 82 95 r2421G162 r2421G163
private theorem r2421S2624N32 : Budget r2421Packed 2421 r2421Den 2624 32 368 := @join r2421Packed 2421 r2421Den 2624 16 16 161 207 r2421G164 r2421G165
private theorem r2421S2656N32 : Budget r2421Packed 2421 r2421Den 2656 32 541 := @join r2421Packed 2421 r2421Den 2656 16 16 391 150 r2421G166 r2421G167
private theorem r2421S2688N20 : Budget r2421Packed 2421 r2421Den 2688 20 10 := @join r2421Packed 2421 r2421Den 2688 16 4 10 0 r2421G168 r2421G169
private theorem r2421S2304N64 : Budget r2421Packed 2421 r2421Den 2304 64 4 := @join r2421Packed 2421 r2421Den 2304 32 32 2 2 r2421S2304N32 r2421S2336N32
private theorem r2421S2368N64 : Budget r2421Packed 2421 r2421Den 2368 64 144 := @join r2421Packed 2421 r2421Den 2368 32 32 80 64 r2421S2368N32 r2421S2400N32
private theorem r2421S2432N64 : Budget r2421Packed 2421 r2421Den 2432 64 105 := @join r2421Packed 2421 r2421Den 2432 32 32 56 49 r2421S2432N32 r2421S2464N32
private theorem r2421S2496N64 : Budget r2421Packed 2421 r2421Den 2496 64 177 := @join r2421Packed 2421 r2421Den 2496 32 32 72 105 r2421S2496N32 r2421S2528N32
private theorem r2421S2560N64 : Budget r2421Packed 2421 r2421Den 2560 64 322 := @join r2421Packed 2421 r2421Den 2560 32 32 145 177 r2421S2560N32 r2421S2592N32
private theorem r2421S2624N64 : Budget r2421Packed 2421 r2421Den 2624 64 909 := @join r2421Packed 2421 r2421Den 2624 32 32 368 541 r2421S2624N32 r2421S2656N32
private theorem r2421S2304N128 : Budget r2421Packed 2421 r2421Den 2304 128 148 := @join r2421Packed 2421 r2421Den 2304 64 64 4 144 r2421S2304N64 r2421S2368N64
private theorem r2421S2432N128 : Budget r2421Packed 2421 r2421Den 2432 128 282 := @join r2421Packed 2421 r2421Den 2432 64 64 105 177 r2421S2432N64 r2421S2496N64
private theorem r2421S2560N128 : Budget r2421Packed 2421 r2421Den 2560 128 1231 := @join r2421Packed 2421 r2421Den 2560 64 64 322 909 r2421S2560N64 r2421S2624N64
private theorem r2421S2304N256 : Budget r2421Packed 2421 r2421Den 2304 256 430 := @join r2421Packed 2421 r2421Den 2304 128 128 148 282 r2421S2304N128 r2421S2432N128
private theorem r2421S2560N148 : Budget r2421Packed 2421 r2421Den 2560 148 1241 := @join r2421Packed 2421 r2421Den 2560 128 20 1231 10 r2421S2560N128 r2421S2688N20
private theorem r2421S2304N404 : Budget r2421Packed 2421 r2421Den 2304 404 1671 := @join r2421Packed 2421 r2421Den 2304 256 148 430 1241 r2421S2304N256 r2421S2560N148
theorem r2421Part3 : Budget r2421Packed 2421 r2421Den 2304 404 1671 := r2421S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
