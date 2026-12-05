import Round2uBatch2341Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2341G144 : Budget r2341Packed 2341 r2341Den 2304 16 1 := by decide +kernel
private theorem r2341G145 : Budget r2341Packed 2341 r2341Den 2320 16 6 := by decide +kernel
private theorem r2341G146 : Budget r2341Packed 2341 r2341Den 2336 16 38 := by decide +kernel
private theorem r2341G147 : Budget r2341Packed 2341 r2341Den 2352 16 19 := by decide +kernel
private theorem r2341G148 : Budget r2341Packed 2341 r2341Den 2368 16 7 := by decide +kernel
private theorem r2341G149 : Budget r2341Packed 2341 r2341Den 2384 16 9 := by decide +kernel
private theorem r2341G150 : Budget r2341Packed 2341 r2341Den 2400 16 13 := by decide +kernel
private theorem r2341G151 : Budget r2341Packed 2341 r2341Den 2416 16 5 := by decide +kernel
private theorem r2341G152 : Budget r2341Packed 2341 r2341Den 2432 16 6 := by decide +kernel
private theorem r2341G153 : Budget r2341Packed 2341 r2341Den 2448 16 5 := by decide +kernel
private theorem r2341G154 : Budget r2341Packed 2341 r2341Den 2464 16 5 := by decide +kernel
private theorem r2341G155 : Budget r2341Packed 2341 r2341Den 2480 16 4 := by decide +kernel
private theorem r2341G156 : Budget r2341Packed 2341 r2341Den 2496 16 3 := by decide +kernel
private theorem r2341G157 : Budget r2341Packed 2341 r2341Den 2512 16 4 := by decide +kernel
private theorem r2341G158 : Budget r2341Packed 2341 r2341Den 2528 16 8 := by decide +kernel
private theorem r2341G159 : Budget r2341Packed 2341 r2341Den 2544 16 10 := by decide +kernel
private theorem r2341G160 : Budget r2341Packed 2341 r2341Den 2560 16 10 := by decide +kernel
private theorem r2341G161 : Budget r2341Packed 2341 r2341Den 2576 16 8 := by decide +kernel
private theorem r2341G162 : Budget r2341Packed 2341 r2341Den 2592 16 13 := by decide +kernel
private theorem r2341G163 : Budget r2341Packed 2341 r2341Den 2608 16 29 := by decide +kernel
private theorem r2341G164 : Budget r2341Packed 2341 r2341Den 2624 16 19 := by decide +kernel
private theorem r2341G165 : Budget r2341Packed 2341 r2341Den 2640 16 26 := by decide +kernel
private theorem r2341G166 : Budget r2341Packed 2341 r2341Den 2656 16 56 := by decide +kernel
private theorem r2341G167 : Budget r2341Packed 2341 r2341Den 2672 16 48 := by decide +kernel
private theorem r2341G168 : Budget r2341Packed 2341 r2341Den 2688 16 2 := by decide +kernel
private theorem r2341G169 : Budget r2341Packed 2341 r2341Den 2704 4 0 := by decide +kernel
private theorem r2341S2304N32 : Budget r2341Packed 2341 r2341Den 2304 32 7 := @join r2341Packed 2341 r2341Den 2304 16 16 1 6 r2341G144 r2341G145
private theorem r2341S2336N32 : Budget r2341Packed 2341 r2341Den 2336 32 57 := @join r2341Packed 2341 r2341Den 2336 16 16 38 19 r2341G146 r2341G147
private theorem r2341S2368N32 : Budget r2341Packed 2341 r2341Den 2368 32 16 := @join r2341Packed 2341 r2341Den 2368 16 16 7 9 r2341G148 r2341G149
private theorem r2341S2400N32 : Budget r2341Packed 2341 r2341Den 2400 32 18 := @join r2341Packed 2341 r2341Den 2400 16 16 13 5 r2341G150 r2341G151
private theorem r2341S2432N32 : Budget r2341Packed 2341 r2341Den 2432 32 11 := @join r2341Packed 2341 r2341Den 2432 16 16 6 5 r2341G152 r2341G153
private theorem r2341S2464N32 : Budget r2341Packed 2341 r2341Den 2464 32 9 := @join r2341Packed 2341 r2341Den 2464 16 16 5 4 r2341G154 r2341G155
private theorem r2341S2496N32 : Budget r2341Packed 2341 r2341Den 2496 32 7 := @join r2341Packed 2341 r2341Den 2496 16 16 3 4 r2341G156 r2341G157
private theorem r2341S2528N32 : Budget r2341Packed 2341 r2341Den 2528 32 18 := @join r2341Packed 2341 r2341Den 2528 16 16 8 10 r2341G158 r2341G159
private theorem r2341S2560N32 : Budget r2341Packed 2341 r2341Den 2560 32 18 := @join r2341Packed 2341 r2341Den 2560 16 16 10 8 r2341G160 r2341G161
private theorem r2341S2592N32 : Budget r2341Packed 2341 r2341Den 2592 32 42 := @join r2341Packed 2341 r2341Den 2592 16 16 13 29 r2341G162 r2341G163
private theorem r2341S2624N32 : Budget r2341Packed 2341 r2341Den 2624 32 45 := @join r2341Packed 2341 r2341Den 2624 16 16 19 26 r2341G164 r2341G165
private theorem r2341S2656N32 : Budget r2341Packed 2341 r2341Den 2656 32 104 := @join r2341Packed 2341 r2341Den 2656 16 16 56 48 r2341G166 r2341G167
private theorem r2341S2688N20 : Budget r2341Packed 2341 r2341Den 2688 20 2 := @join r2341Packed 2341 r2341Den 2688 16 4 2 0 r2341G168 r2341G169
private theorem r2341S2304N64 : Budget r2341Packed 2341 r2341Den 2304 64 64 := @join r2341Packed 2341 r2341Den 2304 32 32 7 57 r2341S2304N32 r2341S2336N32
private theorem r2341S2368N64 : Budget r2341Packed 2341 r2341Den 2368 64 34 := @join r2341Packed 2341 r2341Den 2368 32 32 16 18 r2341S2368N32 r2341S2400N32
private theorem r2341S2432N64 : Budget r2341Packed 2341 r2341Den 2432 64 20 := @join r2341Packed 2341 r2341Den 2432 32 32 11 9 r2341S2432N32 r2341S2464N32
private theorem r2341S2496N64 : Budget r2341Packed 2341 r2341Den 2496 64 25 := @join r2341Packed 2341 r2341Den 2496 32 32 7 18 r2341S2496N32 r2341S2528N32
private theorem r2341S2560N64 : Budget r2341Packed 2341 r2341Den 2560 64 60 := @join r2341Packed 2341 r2341Den 2560 32 32 18 42 r2341S2560N32 r2341S2592N32
private theorem r2341S2624N64 : Budget r2341Packed 2341 r2341Den 2624 64 149 := @join r2341Packed 2341 r2341Den 2624 32 32 45 104 r2341S2624N32 r2341S2656N32
private theorem r2341S2304N128 : Budget r2341Packed 2341 r2341Den 2304 128 98 := @join r2341Packed 2341 r2341Den 2304 64 64 64 34 r2341S2304N64 r2341S2368N64
private theorem r2341S2432N128 : Budget r2341Packed 2341 r2341Den 2432 128 45 := @join r2341Packed 2341 r2341Den 2432 64 64 20 25 r2341S2432N64 r2341S2496N64
private theorem r2341S2560N128 : Budget r2341Packed 2341 r2341Den 2560 128 209 := @join r2341Packed 2341 r2341Den 2560 64 64 60 149 r2341S2560N64 r2341S2624N64
private theorem r2341S2304N256 : Budget r2341Packed 2341 r2341Den 2304 256 143 := @join r2341Packed 2341 r2341Den 2304 128 128 98 45 r2341S2304N128 r2341S2432N128
private theorem r2341S2560N148 : Budget r2341Packed 2341 r2341Den 2560 148 211 := @join r2341Packed 2341 r2341Den 2560 128 20 209 2 r2341S2560N128 r2341S2688N20
private theorem r2341S2304N404 : Budget r2341Packed 2341 r2341Den 2304 404 354 := @join r2341Packed 2341 r2341Den 2304 256 148 143 211 r2341S2304N256 r2341S2560N148
theorem r2341Part3 : Budget r2341Packed 2341 r2341Den 2304 404 354 := r2341S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
