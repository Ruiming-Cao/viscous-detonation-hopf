import Round2uBatch2356Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2356G144 : Budget r2356Packed 2356 r2356Den 2304 16 1 := by decide +kernel
private theorem r2356G145 : Budget r2356Packed 2356 r2356Den 2320 16 1 := by decide +kernel
private theorem r2356G146 : Budget r2356Packed 2356 r2356Den 2336 16 3 := by decide +kernel
private theorem r2356G147 : Budget r2356Packed 2356 r2356Den 2352 16 9 := by decide +kernel
private theorem r2356G148 : Budget r2356Packed 2356 r2356Den 2368 16 13 := by decide +kernel
private theorem r2356G149 : Budget r2356Packed 2356 r2356Den 2384 16 6 := by decide +kernel
private theorem r2356G150 : Budget r2356Packed 2356 r2356Den 2400 16 4 := by decide +kernel
private theorem r2356G151 : Budget r2356Packed 2356 r2356Den 2416 16 5 := by decide +kernel
private theorem r2356G152 : Budget r2356Packed 2356 r2356Den 2432 16 4 := by decide +kernel
private theorem r2356G153 : Budget r2356Packed 2356 r2356Den 2448 16 2 := by decide +kernel
private theorem r2356G154 : Budget r2356Packed 2356 r2356Den 2464 16 3 := by decide +kernel
private theorem r2356G155 : Budget r2356Packed 2356 r2356Den 2480 16 3 := by decide +kernel
private theorem r2356G156 : Budget r2356Packed 2356 r2356Den 2496 16 5 := by decide +kernel
private theorem r2356G157 : Budget r2356Packed 2356 r2356Den 2512 16 3 := by decide +kernel
private theorem r2356G158 : Budget r2356Packed 2356 r2356Den 2528 16 4 := by decide +kernel
private theorem r2356G159 : Budget r2356Packed 2356 r2356Den 2544 16 7 := by decide +kernel
private theorem r2356G160 : Budget r2356Packed 2356 r2356Den 2560 16 6 := by decide +kernel
private theorem r2356G161 : Budget r2356Packed 2356 r2356Den 2576 16 6 := by decide +kernel
private theorem r2356G162 : Budget r2356Packed 2356 r2356Den 2592 16 10 := by decide +kernel
private theorem r2356G163 : Budget r2356Packed 2356 r2356Den 2608 16 9 := by decide +kernel
private theorem r2356G164 : Budget r2356Packed 2356 r2356Den 2624 16 10 := by decide +kernel
private theorem r2356G165 : Budget r2356Packed 2356 r2356Den 2640 16 22 := by decide +kernel
private theorem r2356G166 : Budget r2356Packed 2356 r2356Den 2656 16 36 := by decide +kernel
private theorem r2356G167 : Budget r2356Packed 2356 r2356Den 2672 16 18 := by decide +kernel
private theorem r2356G168 : Budget r2356Packed 2356 r2356Den 2688 16 1 := by decide +kernel
private theorem r2356G169 : Budget r2356Packed 2356 r2356Den 2704 4 0 := by decide +kernel
private theorem r2356S2304N32 : Budget r2356Packed 2356 r2356Den 2304 32 2 := @join r2356Packed 2356 r2356Den 2304 16 16 1 1 r2356G144 r2356G145
private theorem r2356S2336N32 : Budget r2356Packed 2356 r2356Den 2336 32 12 := @join r2356Packed 2356 r2356Den 2336 16 16 3 9 r2356G146 r2356G147
private theorem r2356S2368N32 : Budget r2356Packed 2356 r2356Den 2368 32 19 := @join r2356Packed 2356 r2356Den 2368 16 16 13 6 r2356G148 r2356G149
private theorem r2356S2400N32 : Budget r2356Packed 2356 r2356Den 2400 32 9 := @join r2356Packed 2356 r2356Den 2400 16 16 4 5 r2356G150 r2356G151
private theorem r2356S2432N32 : Budget r2356Packed 2356 r2356Den 2432 32 6 := @join r2356Packed 2356 r2356Den 2432 16 16 4 2 r2356G152 r2356G153
private theorem r2356S2464N32 : Budget r2356Packed 2356 r2356Den 2464 32 6 := @join r2356Packed 2356 r2356Den 2464 16 16 3 3 r2356G154 r2356G155
private theorem r2356S2496N32 : Budget r2356Packed 2356 r2356Den 2496 32 8 := @join r2356Packed 2356 r2356Den 2496 16 16 5 3 r2356G156 r2356G157
private theorem r2356S2528N32 : Budget r2356Packed 2356 r2356Den 2528 32 11 := @join r2356Packed 2356 r2356Den 2528 16 16 4 7 r2356G158 r2356G159
private theorem r2356S2560N32 : Budget r2356Packed 2356 r2356Den 2560 32 12 := @join r2356Packed 2356 r2356Den 2560 16 16 6 6 r2356G160 r2356G161
private theorem r2356S2592N32 : Budget r2356Packed 2356 r2356Den 2592 32 19 := @join r2356Packed 2356 r2356Den 2592 16 16 10 9 r2356G162 r2356G163
private theorem r2356S2624N32 : Budget r2356Packed 2356 r2356Den 2624 32 32 := @join r2356Packed 2356 r2356Den 2624 16 16 10 22 r2356G164 r2356G165
private theorem r2356S2656N32 : Budget r2356Packed 2356 r2356Den 2656 32 54 := @join r2356Packed 2356 r2356Den 2656 16 16 36 18 r2356G166 r2356G167
private theorem r2356S2688N20 : Budget r2356Packed 2356 r2356Den 2688 20 1 := @join r2356Packed 2356 r2356Den 2688 16 4 1 0 r2356G168 r2356G169
private theorem r2356S2304N64 : Budget r2356Packed 2356 r2356Den 2304 64 14 := @join r2356Packed 2356 r2356Den 2304 32 32 2 12 r2356S2304N32 r2356S2336N32
private theorem r2356S2368N64 : Budget r2356Packed 2356 r2356Den 2368 64 28 := @join r2356Packed 2356 r2356Den 2368 32 32 19 9 r2356S2368N32 r2356S2400N32
private theorem r2356S2432N64 : Budget r2356Packed 2356 r2356Den 2432 64 12 := @join r2356Packed 2356 r2356Den 2432 32 32 6 6 r2356S2432N32 r2356S2464N32
private theorem r2356S2496N64 : Budget r2356Packed 2356 r2356Den 2496 64 19 := @join r2356Packed 2356 r2356Den 2496 32 32 8 11 r2356S2496N32 r2356S2528N32
private theorem r2356S2560N64 : Budget r2356Packed 2356 r2356Den 2560 64 31 := @join r2356Packed 2356 r2356Den 2560 32 32 12 19 r2356S2560N32 r2356S2592N32
private theorem r2356S2624N64 : Budget r2356Packed 2356 r2356Den 2624 64 86 := @join r2356Packed 2356 r2356Den 2624 32 32 32 54 r2356S2624N32 r2356S2656N32
private theorem r2356S2304N128 : Budget r2356Packed 2356 r2356Den 2304 128 42 := @join r2356Packed 2356 r2356Den 2304 64 64 14 28 r2356S2304N64 r2356S2368N64
private theorem r2356S2432N128 : Budget r2356Packed 2356 r2356Den 2432 128 31 := @join r2356Packed 2356 r2356Den 2432 64 64 12 19 r2356S2432N64 r2356S2496N64
private theorem r2356S2560N128 : Budget r2356Packed 2356 r2356Den 2560 128 117 := @join r2356Packed 2356 r2356Den 2560 64 64 31 86 r2356S2560N64 r2356S2624N64
private theorem r2356S2304N256 : Budget r2356Packed 2356 r2356Den 2304 256 73 := @join r2356Packed 2356 r2356Den 2304 128 128 42 31 r2356S2304N128 r2356S2432N128
private theorem r2356S2560N148 : Budget r2356Packed 2356 r2356Den 2560 148 118 := @join r2356Packed 2356 r2356Den 2560 128 20 117 1 r2356S2560N128 r2356S2688N20
private theorem r2356S2304N404 : Budget r2356Packed 2356 r2356Den 2304 404 191 := @join r2356Packed 2356 r2356Den 2304 256 148 73 118 r2356S2304N256 r2356S2560N148
theorem r2356Part3 : Budget r2356Packed 2356 r2356Den 2304 404 191 := r2356S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
