import Round2uBatch2347Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2347G144 : Budget r2347Packed 2347 r2347Den 2304 16 4 := by decide +kernel
private theorem r2347G145 : Budget r2347Packed 2347 r2347Den 2320 16 9 := by decide +kernel
private theorem r2347G146 : Budget r2347Packed 2347 r2347Den 2336 16 32 := by decide +kernel
private theorem r2347G147 : Budget r2347Packed 2347 r2347Den 2352 16 11 := by decide +kernel
private theorem r2347G148 : Budget r2347Packed 2347 r2347Den 2368 16 9 := by decide +kernel
private theorem r2347G149 : Budget r2347Packed 2347 r2347Den 2384 16 4 := by decide +kernel
private theorem r2347G150 : Budget r2347Packed 2347 r2347Den 2400 16 7 := by decide +kernel
private theorem r2347G151 : Budget r2347Packed 2347 r2347Den 2416 16 4 := by decide +kernel
private theorem r2347G152 : Budget r2347Packed 2347 r2347Den 2432 16 4 := by decide +kernel
private theorem r2347G153 : Budget r2347Packed 2347 r2347Den 2448 16 4 := by decide +kernel
private theorem r2347G154 : Budget r2347Packed 2347 r2347Den 2464 16 3 := by decide +kernel
private theorem r2347G155 : Budget r2347Packed 2347 r2347Den 2480 16 1 := by decide +kernel
private theorem r2347G156 : Budget r2347Packed 2347 r2347Den 2496 16 3 := by decide +kernel
private theorem r2347G157 : Budget r2347Packed 2347 r2347Den 2512 16 3 := by decide +kernel
private theorem r2347G158 : Budget r2347Packed 2347 r2347Den 2528 16 6 := by decide +kernel
private theorem r2347G159 : Budget r2347Packed 2347 r2347Den 2544 16 7 := by decide +kernel
private theorem r2347G160 : Budget r2347Packed 2347 r2347Den 2560 16 3 := by decide +kernel
private theorem r2347G161 : Budget r2347Packed 2347 r2347Den 2576 16 13 := by decide +kernel
private theorem r2347G162 : Budget r2347Packed 2347 r2347Den 2592 16 9 := by decide +kernel
private theorem r2347G163 : Budget r2347Packed 2347 r2347Den 2608 16 11 := by decide +kernel
private theorem r2347G164 : Budget r2347Packed 2347 r2347Den 2624 16 15 := by decide +kernel
private theorem r2347G165 : Budget r2347Packed 2347 r2347Den 2640 16 17 := by decide +kernel
private theorem r2347G166 : Budget r2347Packed 2347 r2347Den 2656 16 18 := by decide +kernel
private theorem r2347G167 : Budget r2347Packed 2347 r2347Den 2672 16 26 := by decide +kernel
private theorem r2347G168 : Budget r2347Packed 2347 r2347Den 2688 16 1 := by decide +kernel
private theorem r2347G169 : Budget r2347Packed 2347 r2347Den 2704 4 0 := by decide +kernel
private theorem r2347S2304N32 : Budget r2347Packed 2347 r2347Den 2304 32 13 := @join r2347Packed 2347 r2347Den 2304 16 16 4 9 r2347G144 r2347G145
private theorem r2347S2336N32 : Budget r2347Packed 2347 r2347Den 2336 32 43 := @join r2347Packed 2347 r2347Den 2336 16 16 32 11 r2347G146 r2347G147
private theorem r2347S2368N32 : Budget r2347Packed 2347 r2347Den 2368 32 13 := @join r2347Packed 2347 r2347Den 2368 16 16 9 4 r2347G148 r2347G149
private theorem r2347S2400N32 : Budget r2347Packed 2347 r2347Den 2400 32 11 := @join r2347Packed 2347 r2347Den 2400 16 16 7 4 r2347G150 r2347G151
private theorem r2347S2432N32 : Budget r2347Packed 2347 r2347Den 2432 32 8 := @join r2347Packed 2347 r2347Den 2432 16 16 4 4 r2347G152 r2347G153
private theorem r2347S2464N32 : Budget r2347Packed 2347 r2347Den 2464 32 4 := @join r2347Packed 2347 r2347Den 2464 16 16 3 1 r2347G154 r2347G155
private theorem r2347S2496N32 : Budget r2347Packed 2347 r2347Den 2496 32 6 := @join r2347Packed 2347 r2347Den 2496 16 16 3 3 r2347G156 r2347G157
private theorem r2347S2528N32 : Budget r2347Packed 2347 r2347Den 2528 32 13 := @join r2347Packed 2347 r2347Den 2528 16 16 6 7 r2347G158 r2347G159
private theorem r2347S2560N32 : Budget r2347Packed 2347 r2347Den 2560 32 16 := @join r2347Packed 2347 r2347Den 2560 16 16 3 13 r2347G160 r2347G161
private theorem r2347S2592N32 : Budget r2347Packed 2347 r2347Den 2592 32 20 := @join r2347Packed 2347 r2347Den 2592 16 16 9 11 r2347G162 r2347G163
private theorem r2347S2624N32 : Budget r2347Packed 2347 r2347Den 2624 32 32 := @join r2347Packed 2347 r2347Den 2624 16 16 15 17 r2347G164 r2347G165
private theorem r2347S2656N32 : Budget r2347Packed 2347 r2347Den 2656 32 44 := @join r2347Packed 2347 r2347Den 2656 16 16 18 26 r2347G166 r2347G167
private theorem r2347S2688N20 : Budget r2347Packed 2347 r2347Den 2688 20 1 := @join r2347Packed 2347 r2347Den 2688 16 4 1 0 r2347G168 r2347G169
private theorem r2347S2304N64 : Budget r2347Packed 2347 r2347Den 2304 64 56 := @join r2347Packed 2347 r2347Den 2304 32 32 13 43 r2347S2304N32 r2347S2336N32
private theorem r2347S2368N64 : Budget r2347Packed 2347 r2347Den 2368 64 24 := @join r2347Packed 2347 r2347Den 2368 32 32 13 11 r2347S2368N32 r2347S2400N32
private theorem r2347S2432N64 : Budget r2347Packed 2347 r2347Den 2432 64 12 := @join r2347Packed 2347 r2347Den 2432 32 32 8 4 r2347S2432N32 r2347S2464N32
private theorem r2347S2496N64 : Budget r2347Packed 2347 r2347Den 2496 64 19 := @join r2347Packed 2347 r2347Den 2496 32 32 6 13 r2347S2496N32 r2347S2528N32
private theorem r2347S2560N64 : Budget r2347Packed 2347 r2347Den 2560 64 36 := @join r2347Packed 2347 r2347Den 2560 32 32 16 20 r2347S2560N32 r2347S2592N32
private theorem r2347S2624N64 : Budget r2347Packed 2347 r2347Den 2624 64 76 := @join r2347Packed 2347 r2347Den 2624 32 32 32 44 r2347S2624N32 r2347S2656N32
private theorem r2347S2304N128 : Budget r2347Packed 2347 r2347Den 2304 128 80 := @join r2347Packed 2347 r2347Den 2304 64 64 56 24 r2347S2304N64 r2347S2368N64
private theorem r2347S2432N128 : Budget r2347Packed 2347 r2347Den 2432 128 31 := @join r2347Packed 2347 r2347Den 2432 64 64 12 19 r2347S2432N64 r2347S2496N64
private theorem r2347S2560N128 : Budget r2347Packed 2347 r2347Den 2560 128 112 := @join r2347Packed 2347 r2347Den 2560 64 64 36 76 r2347S2560N64 r2347S2624N64
private theorem r2347S2304N256 : Budget r2347Packed 2347 r2347Den 2304 256 111 := @join r2347Packed 2347 r2347Den 2304 128 128 80 31 r2347S2304N128 r2347S2432N128
private theorem r2347S2560N148 : Budget r2347Packed 2347 r2347Den 2560 148 113 := @join r2347Packed 2347 r2347Den 2560 128 20 112 1 r2347S2560N128 r2347S2688N20
private theorem r2347S2304N404 : Budget r2347Packed 2347 r2347Den 2304 404 224 := @join r2347Packed 2347 r2347Den 2304 256 148 111 113 r2347S2304N256 r2347S2560N148
theorem r2347Part3 : Budget r2347Packed 2347 r2347Den 2304 404 224 := r2347S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
