import Round2uBatch2263Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2263G144 : Budget r2263Packed 2263 r2263Den 2304 16 5 := by decide +kernel
private theorem r2263G145 : Budget r2263Packed 2263 r2263Den 2320 16 6 := by decide +kernel
private theorem r2263G146 : Budget r2263Packed 2263 r2263Den 2336 16 3 := by decide +kernel
private theorem r2263G147 : Budget r2263Packed 2263 r2263Den 2352 16 2 := by decide +kernel
private theorem r2263G148 : Budget r2263Packed 2263 r2263Den 2368 16 2 := by decide +kernel
private theorem r2263G149 : Budget r2263Packed 2263 r2263Den 2384 16 1 := by decide +kernel
private theorem r2263G150 : Budget r2263Packed 2263 r2263Den 2400 16 1 := by decide +kernel
private theorem r2263G151 : Budget r2263Packed 2263 r2263Den 2416 16 1 := by decide +kernel
private theorem r2263G152 : Budget r2263Packed 2263 r2263Den 2432 16 1 := by decide +kernel
private theorem r2263G153 : Budget r2263Packed 2263 r2263Den 2448 16 1 := by decide +kernel
private theorem r2263G154 : Budget r2263Packed 2263 r2263Den 2464 16 1 := by decide +kernel
private theorem r2263G155 : Budget r2263Packed 2263 r2263Den 2480 16 1 := by decide +kernel
private theorem r2263G156 : Budget r2263Packed 2263 r2263Den 2496 16 1 := by decide +kernel
private theorem r2263G157 : Budget r2263Packed 2263 r2263Den 2512 16 1 := by decide +kernel
private theorem r2263G158 : Budget r2263Packed 2263 r2263Den 2528 16 1 := by decide +kernel
private theorem r2263G159 : Budget r2263Packed 2263 r2263Den 2544 16 1 := by decide +kernel
private theorem r2263G160 : Budget r2263Packed 2263 r2263Den 2560 16 1 := by decide +kernel
private theorem r2263G161 : Budget r2263Packed 2263 r2263Den 2576 16 1 := by decide +kernel
private theorem r2263G162 : Budget r2263Packed 2263 r2263Den 2592 16 2 := by decide +kernel
private theorem r2263G163 : Budget r2263Packed 2263 r2263Den 2608 16 1 := by decide +kernel
private theorem r2263G164 : Budget r2263Packed 2263 r2263Den 2624 16 2 := by decide +kernel
private theorem r2263G165 : Budget r2263Packed 2263 r2263Den 2640 16 3 := by decide +kernel
private theorem r2263G166 : Budget r2263Packed 2263 r2263Den 2656 16 3 := by decide +kernel
private theorem r2263G167 : Budget r2263Packed 2263 r2263Den 2672 16 3 := by decide +kernel
private theorem r2263G168 : Budget r2263Packed 2263 r2263Den 2688 16 1 := by decide +kernel
private theorem r2263G169 : Budget r2263Packed 2263 r2263Den 2704 4 0 := by decide +kernel
private theorem r2263S2304N32 : Budget r2263Packed 2263 r2263Den 2304 32 11 := @join r2263Packed 2263 r2263Den 2304 16 16 5 6 r2263G144 r2263G145
private theorem r2263S2336N32 : Budget r2263Packed 2263 r2263Den 2336 32 5 := @join r2263Packed 2263 r2263Den 2336 16 16 3 2 r2263G146 r2263G147
private theorem r2263S2368N32 : Budget r2263Packed 2263 r2263Den 2368 32 3 := @join r2263Packed 2263 r2263Den 2368 16 16 2 1 r2263G148 r2263G149
private theorem r2263S2400N32 : Budget r2263Packed 2263 r2263Den 2400 32 2 := @join r2263Packed 2263 r2263Den 2400 16 16 1 1 r2263G150 r2263G151
private theorem r2263S2432N32 : Budget r2263Packed 2263 r2263Den 2432 32 2 := @join r2263Packed 2263 r2263Den 2432 16 16 1 1 r2263G152 r2263G153
private theorem r2263S2464N32 : Budget r2263Packed 2263 r2263Den 2464 32 2 := @join r2263Packed 2263 r2263Den 2464 16 16 1 1 r2263G154 r2263G155
private theorem r2263S2496N32 : Budget r2263Packed 2263 r2263Den 2496 32 2 := @join r2263Packed 2263 r2263Den 2496 16 16 1 1 r2263G156 r2263G157
private theorem r2263S2528N32 : Budget r2263Packed 2263 r2263Den 2528 32 2 := @join r2263Packed 2263 r2263Den 2528 16 16 1 1 r2263G158 r2263G159
private theorem r2263S2560N32 : Budget r2263Packed 2263 r2263Den 2560 32 2 := @join r2263Packed 2263 r2263Den 2560 16 16 1 1 r2263G160 r2263G161
private theorem r2263S2592N32 : Budget r2263Packed 2263 r2263Den 2592 32 3 := @join r2263Packed 2263 r2263Den 2592 16 16 2 1 r2263G162 r2263G163
private theorem r2263S2624N32 : Budget r2263Packed 2263 r2263Den 2624 32 5 := @join r2263Packed 2263 r2263Den 2624 16 16 2 3 r2263G164 r2263G165
private theorem r2263S2656N32 : Budget r2263Packed 2263 r2263Den 2656 32 6 := @join r2263Packed 2263 r2263Den 2656 16 16 3 3 r2263G166 r2263G167
private theorem r2263S2688N20 : Budget r2263Packed 2263 r2263Den 2688 20 1 := @join r2263Packed 2263 r2263Den 2688 16 4 1 0 r2263G168 r2263G169
private theorem r2263S2304N64 : Budget r2263Packed 2263 r2263Den 2304 64 16 := @join r2263Packed 2263 r2263Den 2304 32 32 11 5 r2263S2304N32 r2263S2336N32
private theorem r2263S2368N64 : Budget r2263Packed 2263 r2263Den 2368 64 5 := @join r2263Packed 2263 r2263Den 2368 32 32 3 2 r2263S2368N32 r2263S2400N32
private theorem r2263S2432N64 : Budget r2263Packed 2263 r2263Den 2432 64 4 := @join r2263Packed 2263 r2263Den 2432 32 32 2 2 r2263S2432N32 r2263S2464N32
private theorem r2263S2496N64 : Budget r2263Packed 2263 r2263Den 2496 64 4 := @join r2263Packed 2263 r2263Den 2496 32 32 2 2 r2263S2496N32 r2263S2528N32
private theorem r2263S2560N64 : Budget r2263Packed 2263 r2263Den 2560 64 5 := @join r2263Packed 2263 r2263Den 2560 32 32 2 3 r2263S2560N32 r2263S2592N32
private theorem r2263S2624N64 : Budget r2263Packed 2263 r2263Den 2624 64 11 := @join r2263Packed 2263 r2263Den 2624 32 32 5 6 r2263S2624N32 r2263S2656N32
private theorem r2263S2304N128 : Budget r2263Packed 2263 r2263Den 2304 128 21 := @join r2263Packed 2263 r2263Den 2304 64 64 16 5 r2263S2304N64 r2263S2368N64
private theorem r2263S2432N128 : Budget r2263Packed 2263 r2263Den 2432 128 8 := @join r2263Packed 2263 r2263Den 2432 64 64 4 4 r2263S2432N64 r2263S2496N64
private theorem r2263S2560N128 : Budget r2263Packed 2263 r2263Den 2560 128 16 := @join r2263Packed 2263 r2263Den 2560 64 64 5 11 r2263S2560N64 r2263S2624N64
private theorem r2263S2304N256 : Budget r2263Packed 2263 r2263Den 2304 256 29 := @join r2263Packed 2263 r2263Den 2304 128 128 21 8 r2263S2304N128 r2263S2432N128
private theorem r2263S2560N148 : Budget r2263Packed 2263 r2263Den 2560 148 17 := @join r2263Packed 2263 r2263Den 2560 128 20 16 1 r2263S2560N128 r2263S2688N20
private theorem r2263S2304N404 : Budget r2263Packed 2263 r2263Den 2304 404 46 := @join r2263Packed 2263 r2263Den 2304 256 148 29 17 r2263S2304N256 r2263S2560N148
theorem r2263Part3 : Budget r2263Packed 2263 r2263Den 2304 404 46 := r2263S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
