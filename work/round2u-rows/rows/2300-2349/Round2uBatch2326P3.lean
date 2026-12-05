import Round2uBatch2326Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2326G144 : Budget r2326Packed 2326 r2326Den 2304 16 17 := by decide +kernel
private theorem r2326G145 : Budget r2326Packed 2326 r2326Den 2320 16 47 := by decide +kernel
private theorem r2326G146 : Budget r2326Packed 2326 r2326Den 2336 16 29 := by decide +kernel
private theorem r2326G147 : Budget r2326Packed 2326 r2326Den 2352 16 26 := by decide +kernel
private theorem r2326G148 : Budget r2326Packed 2326 r2326Den 2368 16 15 := by decide +kernel
private theorem r2326G149 : Budget r2326Packed 2326 r2326Den 2384 16 7 := by decide +kernel
private theorem r2326G150 : Budget r2326Packed 2326 r2326Den 2400 16 11 := by decide +kernel
private theorem r2326G151 : Budget r2326Packed 2326 r2326Den 2416 16 7 := by decide +kernel
private theorem r2326G152 : Budget r2326Packed 2326 r2326Den 2432 16 6 := by decide +kernel
private theorem r2326G153 : Budget r2326Packed 2326 r2326Den 2448 16 7 := by decide +kernel
private theorem r2326G154 : Budget r2326Packed 2326 r2326Den 2464 16 5 := by decide +kernel
private theorem r2326G155 : Budget r2326Packed 2326 r2326Den 2480 16 4 := by decide +kernel
private theorem r2326G156 : Budget r2326Packed 2326 r2326Den 2496 16 6 := by decide +kernel
private theorem r2326G157 : Budget r2326Packed 2326 r2326Den 2512 16 4 := by decide +kernel
private theorem r2326G158 : Budget r2326Packed 2326 r2326Den 2528 16 7 := by decide +kernel
private theorem r2326G159 : Budget r2326Packed 2326 r2326Den 2544 16 13 := by decide +kernel
private theorem r2326G160 : Budget r2326Packed 2326 r2326Den 2560 16 11 := by decide +kernel
private theorem r2326G161 : Budget r2326Packed 2326 r2326Den 2576 16 12 := by decide +kernel
private theorem r2326G162 : Budget r2326Packed 2326 r2326Den 2592 16 13 := by decide +kernel
private theorem r2326G163 : Budget r2326Packed 2326 r2326Den 2608 16 16 := by decide +kernel
private theorem r2326G164 : Budget r2326Packed 2326 r2326Den 2624 16 20 := by decide +kernel
private theorem r2326G165 : Budget r2326Packed 2326 r2326Den 2640 16 34 := by decide +kernel
private theorem r2326G166 : Budget r2326Packed 2326 r2326Den 2656 16 74 := by decide +kernel
private theorem r2326G167 : Budget r2326Packed 2326 r2326Den 2672 16 46 := by decide +kernel
private theorem r2326G168 : Budget r2326Packed 2326 r2326Den 2688 16 2 := by decide +kernel
private theorem r2326G169 : Budget r2326Packed 2326 r2326Den 2704 4 0 := by decide +kernel
private theorem r2326S2304N32 : Budget r2326Packed 2326 r2326Den 2304 32 64 := @join r2326Packed 2326 r2326Den 2304 16 16 17 47 r2326G144 r2326G145
private theorem r2326S2336N32 : Budget r2326Packed 2326 r2326Den 2336 32 55 := @join r2326Packed 2326 r2326Den 2336 16 16 29 26 r2326G146 r2326G147
private theorem r2326S2368N32 : Budget r2326Packed 2326 r2326Den 2368 32 22 := @join r2326Packed 2326 r2326Den 2368 16 16 15 7 r2326G148 r2326G149
private theorem r2326S2400N32 : Budget r2326Packed 2326 r2326Den 2400 32 18 := @join r2326Packed 2326 r2326Den 2400 16 16 11 7 r2326G150 r2326G151
private theorem r2326S2432N32 : Budget r2326Packed 2326 r2326Den 2432 32 13 := @join r2326Packed 2326 r2326Den 2432 16 16 6 7 r2326G152 r2326G153
private theorem r2326S2464N32 : Budget r2326Packed 2326 r2326Den 2464 32 9 := @join r2326Packed 2326 r2326Den 2464 16 16 5 4 r2326G154 r2326G155
private theorem r2326S2496N32 : Budget r2326Packed 2326 r2326Den 2496 32 10 := @join r2326Packed 2326 r2326Den 2496 16 16 6 4 r2326G156 r2326G157
private theorem r2326S2528N32 : Budget r2326Packed 2326 r2326Den 2528 32 20 := @join r2326Packed 2326 r2326Den 2528 16 16 7 13 r2326G158 r2326G159
private theorem r2326S2560N32 : Budget r2326Packed 2326 r2326Den 2560 32 23 := @join r2326Packed 2326 r2326Den 2560 16 16 11 12 r2326G160 r2326G161
private theorem r2326S2592N32 : Budget r2326Packed 2326 r2326Den 2592 32 29 := @join r2326Packed 2326 r2326Den 2592 16 16 13 16 r2326G162 r2326G163
private theorem r2326S2624N32 : Budget r2326Packed 2326 r2326Den 2624 32 54 := @join r2326Packed 2326 r2326Den 2624 16 16 20 34 r2326G164 r2326G165
private theorem r2326S2656N32 : Budget r2326Packed 2326 r2326Den 2656 32 120 := @join r2326Packed 2326 r2326Den 2656 16 16 74 46 r2326G166 r2326G167
private theorem r2326S2688N20 : Budget r2326Packed 2326 r2326Den 2688 20 2 := @join r2326Packed 2326 r2326Den 2688 16 4 2 0 r2326G168 r2326G169
private theorem r2326S2304N64 : Budget r2326Packed 2326 r2326Den 2304 64 119 := @join r2326Packed 2326 r2326Den 2304 32 32 64 55 r2326S2304N32 r2326S2336N32
private theorem r2326S2368N64 : Budget r2326Packed 2326 r2326Den 2368 64 40 := @join r2326Packed 2326 r2326Den 2368 32 32 22 18 r2326S2368N32 r2326S2400N32
private theorem r2326S2432N64 : Budget r2326Packed 2326 r2326Den 2432 64 22 := @join r2326Packed 2326 r2326Den 2432 32 32 13 9 r2326S2432N32 r2326S2464N32
private theorem r2326S2496N64 : Budget r2326Packed 2326 r2326Den 2496 64 30 := @join r2326Packed 2326 r2326Den 2496 32 32 10 20 r2326S2496N32 r2326S2528N32
private theorem r2326S2560N64 : Budget r2326Packed 2326 r2326Den 2560 64 52 := @join r2326Packed 2326 r2326Den 2560 32 32 23 29 r2326S2560N32 r2326S2592N32
private theorem r2326S2624N64 : Budget r2326Packed 2326 r2326Den 2624 64 174 := @join r2326Packed 2326 r2326Den 2624 32 32 54 120 r2326S2624N32 r2326S2656N32
private theorem r2326S2304N128 : Budget r2326Packed 2326 r2326Den 2304 128 159 := @join r2326Packed 2326 r2326Den 2304 64 64 119 40 r2326S2304N64 r2326S2368N64
private theorem r2326S2432N128 : Budget r2326Packed 2326 r2326Den 2432 128 52 := @join r2326Packed 2326 r2326Den 2432 64 64 22 30 r2326S2432N64 r2326S2496N64
private theorem r2326S2560N128 : Budget r2326Packed 2326 r2326Den 2560 128 226 := @join r2326Packed 2326 r2326Den 2560 64 64 52 174 r2326S2560N64 r2326S2624N64
private theorem r2326S2304N256 : Budget r2326Packed 2326 r2326Den 2304 256 211 := @join r2326Packed 2326 r2326Den 2304 128 128 159 52 r2326S2304N128 r2326S2432N128
private theorem r2326S2560N148 : Budget r2326Packed 2326 r2326Den 2560 148 228 := @join r2326Packed 2326 r2326Den 2560 128 20 226 2 r2326S2560N128 r2326S2688N20
private theorem r2326S2304N404 : Budget r2326Packed 2326 r2326Den 2304 404 439 := @join r2326Packed 2326 r2326Den 2304 256 148 211 228 r2326S2304N256 r2326S2560N148
theorem r2326Part3 : Budget r2326Packed 2326 r2326Den 2304 404 439 := r2326S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
